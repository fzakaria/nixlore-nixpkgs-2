From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uasm: fix compilation on darwin; _7zz: cross-compilation fixes
Date: Tue, 19 Apr 2022 08:16:48 +0000
Message-ID: <169232.rc852733121@nixpkgs.nixlore.dev>
In-Reply-To: <169232.patch.21a40059dd8d@nixpkgs.nixlore.dev>
References: <169232@nixpkgs.nixlore.dev> <169232.patch.21a40059dd8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169232#discussion_r852733121
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
> @@ -2,23 +2,27 @@
> [...]
>  
>    # RAR code is under non-free unRAR license
>    # see the meta.license section below for more details
>  , enableUnfree ? false
> +
> +  # For tests
> +, _7zz
> +, testVersion

See passthru comment
