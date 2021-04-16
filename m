From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntp: set platforms to unix
Date: Fri, 16 Apr 2021 19:34:30 +0000
Message-ID: <119644.rc615081051@nixpkgs.nixlore.dev>
In-Reply-To: <119644.patch.a5b9436613c9@nixpkgs.nixlore.dev>
References: <119644@nixpkgs.nixlore.dev> <119644.patch.a5b9436613c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119644#discussion_r615081051
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ntp/default.nix b/pkgs/tools/networking/ntp/default.nix
> @@ -47,6 +47,6 @@ stdenv.mkDerivation rec {
>        url = "https://www.eecis.udel.edu/~mills/ntp/html/copyright.html";
>      };
>      maintainers = with maintainers; [ eelco thoughtpolice ];
> -    platforms = platforms.linux;
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
    platforms = platforms.unix;
```
