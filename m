From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clpm: 0.3.6 -> 0.4.1
Date: Wed, 27 Oct 2021 19:39:12 +0000
Message-ID: <143163.rc737788008@nixpkgs.nixlore.dev>
In-Reply-To: <143163.patch.6342c815e3e1@nixpkgs.nixlore.dev>
References: <143163@nixpkgs.nixlore.dev> <143163.patch.6342c815e3e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143163#discussion_r737788008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/clpm/default.nix b/pkgs/development/tools/clpm/default.nix
> @@ -48,6 +62,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://www.clpm.dev/";
>      license = licenses.bsd2;
>      maintainers = [ maintainers.petterstorvik ];
> -    platforms = platforms.all;
> +    platforms = lib.platforms.linux;

```suggestion
    platforms = platforms.linux;
```
