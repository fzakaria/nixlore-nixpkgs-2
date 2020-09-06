From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos/cinnamon: init
Date: Sun, 06 Sep 2020 16:35:13 +0000
Message-ID: <97256.rc484089997@nixpkgs.nixlore.dev>
In-Reply-To: <97256.patch.a5a97c3f64e7@nixpkgs.nixlore.dev>
References: <97256@nixpkgs.nixlore.dev> <97256.patch.a5a97c3f64e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97256#discussion_r484089997
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/mint-x-icons/default.nix b/pkgs/desktops/cinnamon/mint-x-icons/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +, gtk3
> +, humanity-icon-theme
> +, ubuntu-themes
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "mint-x-icons";
> +  version = "1.5.5";

`mint-x-icons` is already packaged in `pkgs/data/icons`. Maybe just move it `pkgs/desktop/cinnamon`.
