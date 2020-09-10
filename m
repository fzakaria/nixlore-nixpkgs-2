From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knightos-mkrom: unstable-2020-06-11 -> 1.0.2
Date: Thu, 10 Sep 2020 05:01:31 +0000
Message-ID: <97545.rc486064443@nixpkgs.nixlore.dev>
In-Reply-To: <97545.patch.9101eede6e7a@nixpkgs.nixlore.dev>
References: <97545@nixpkgs.nixlore.dev> <97545.patch.9101eede6e7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97545#discussion_r486064443
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/knightos/mkrom/default.nix b/pkgs/development/tools/knightos/mkrom/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "1.0.2";
>  
>    src = fetchFromGitHub {
>      owner = "KnightOS";
>      repo = "mkrom";
> -    rev = "7a735ecbe09409e74680a9dc1c50dd4db99a409f";
> -    sha256 = "18h7a0fb5zb991iy9ljpknmk9qvl9nz3yh1zh5bm399rpxn4nzx3";
> +    rev = "${version}";

```suggestion
    rev = version;
```
