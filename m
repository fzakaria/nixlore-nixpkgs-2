From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sleek-grub-theme: init at unstable-2022-06-04
Date: Sun, 10 Sep 2023 15:18:14 +0000
Message-ID: <254329.rc1320787780@nixpkgs.nixlore.dev>
In-Reply-To: <254329.rc1320783902@nixpkgs.nixlore.dev>
References: <254329@nixpkgs.nixlore.dev> <254329.rc1320783902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254329#discussion_r1320787780
X-GitHub-Login: luochen1990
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

OK,  then I'll just leave it unchanged,  unless there is more specific guide.
