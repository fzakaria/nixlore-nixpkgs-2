From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sleek-grub-theme: init at unstable-2022-06-04
Date: Sun, 10 Sep 2023 15:11:17 +0000
Message-ID: <254329.rc1320786829@nixpkgs.nixlore.dev>
In-Reply-To: <254329.rc1320783902@nixpkgs.nixlore.dev>
References: <254329@nixpkgs.nixlore.dev> <254329.rc1320783902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254329#discussion_r1320786829
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/sleek-grub-theme/package.nix b/pkgs/by-name/sl/sleek-grub-theme/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, withBanner ? "Grub Bootloader" # use override to specify your own banner text
> +, style ? "white" # use override to specify one of "dark" / "orange" / "bigSur"
> +}:
> +stdenv.mkDerivation {
> +  pname = "sleek-grub-theme";
> +  version = "unstable-2022-06-04";

I do not know 🙃.  Leave it unchanged or use something like `0.0.0-unstable-2022-06-04`.
