From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarsnap: add package option
Date: Fri, 21 Jul 2023 09:35:17 +0000
Message-ID: <244467.rc1270470931@nixpkgs.nixlore.dev>
In-Reply-To: <244467@nixpkgs.nixlore.dev>
References: <244467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244467#discussion_r1270470931
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/tarsnap/default.nix b/pkgs/tools/backup/tarsnap/default.nix
> @@ -39,6 +39,7 @@ stdenv.mkDerivation rec {
>      homepage    = "http://www.tarsnap.com/";
>      license     = lib.licenses.unfree;
>      platforms   = lib.platforms.unix;
> +    mainProgram = pname;

```suggestion
```
that's the default, no need to set it
