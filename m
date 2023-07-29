From: "hugopl" <hugopl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtfm: init at 0.2.2
Date: Sat, 29 Jul 2023 00:47:54 +0000
Message-ID: <244326.rc1278193439@nixpkgs.nixlore.dev>
In-Reply-To: <244326.patch.b90555efe6e5@nixpkgs.nixlore.dev>
References: <244326@nixpkgs.nixlore.dev> <244326.patch.b90555efe6e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244326#discussion_r1278193439
X-GitHub-Login: hugopl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rtfm/default.nix b/pkgs/applications/misc/rtfm/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    hash = "sha256-SmQq3hG94oV346dHtqTHC0xE4cWB3rspD3XXu+mSI8Q=";
> +  };
> +
> +  patches = [
> +    # 1) fixed gi-crystal binding generator command
> +    # 2) removed `-v` arg to `cp` command to prevent build failure due to stdout buffer overflow
> +    # 3) added commands to build gschemas and update icon-cache
> +    ./patches/make.patch

Usually distros run these command for any packages that install files on specific dirs used by these commands.
