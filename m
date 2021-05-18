From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 247.6 -> 248.3
Date: Tue, 18 May 2021 09:51:29 +0000
Message-ID: <123476.rc634224672@nixpkgs.nixlore.dev>
In-Reply-To: <123476.patch.cd3fc12adc75@nixpkgs.nixlore.dev>
References: <123476@nixpkgs.nixlore.dev> <123476.patch.cd3fc12adc75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123476#discussion_r634224672
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -151,12 +152,6 @@ stdenv.mkDerivation {
>      ./0017-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
>      ./0018-logind-seat-debus-show-CanMultiSession-again.patch
>      ./0019-pkg-config-derive-prefix-from-prefix.patch
> -
> -    # Fix -Werror=format.
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
