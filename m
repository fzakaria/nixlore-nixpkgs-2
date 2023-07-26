From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_upower:_1.90.0_=E2=86=92_1.90.2?=
Date: Wed, 26 Jul 2023 22:40:23 +0000
Message-ID: <243217.rc1275549324@nixpkgs.nixlore.dev>
In-Reply-To: <243217.patch.d08e84b3be26@nixpkgs.nixlore.dev>
References: <243217@nixpkgs.nixlore.dev> <243217.patch.d08e84b3be26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243217#discussion_r1275549324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/upower/default.nix b/pkgs/os-specific/linux/upower/default.nix
> @@ -71,6 +77,14 @@ stdenv.mkDerivation rec {
>      systemd
>      # Duplicate from nativeCheckInputs until https://github.com/NixOS/nixpkgs/issues/161570 is solved
>      umockdev
> +
> +    # For installed tests.
> +    (python3.withPackages (pp: [

This is normally ps
