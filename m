From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ride: init at 4.5.4097
Date: Mon, 22 Jan 2024 18:21:07 +0000
Message-ID: <250627.rc1462241679@nixpkgs.nixlore.dev>
In-Reply-To: <250627.rc1462204676@nixpkgs.nixlore.dev>
References: <250627@nixpkgs.nixlore.dev> <250627.rc1462204676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250627#discussion_r1462241679
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ride/package.nix b/pkgs/by-name/ri/ride/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +, buildNpmPackage
> +, fetchFromGitHub
> +, substituteAll
> +
> +, jq
> +, moreutils
> +, zip
> +, makeWrapper

Now that I think about what I just said: the wayland-ozone trick might not actually work with the binary wrapper, as it's using shell-only stuff.... I'll have to revert the chane it in this case.
I think I'll wait until someone actually has issues with darwin to use the binary wrapper.
