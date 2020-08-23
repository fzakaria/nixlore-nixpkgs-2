From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvm2: support static compilation
Date: Sun, 23 Aug 2020 14:05:11 +0000
Message-ID: <96014.rc475223655@nixpkgs.nixlore.dev>
In-Reply-To: <96014.patch.bb9c1e548319@nixpkgs.nixlore.dev>
References: <96014@nixpkgs.nixlore.dev> <96014.patch.bb9c1e548319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96014#discussion_r475223655
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
> @@ -31,11 +31,12 @@ stdenv.mkDerivation rec {
>      "--enable-pkgconfig"
>      "--with-default-locking-dir=/run/lock/lvm"
>      "--with-default-run-dir=/run/lvm"
> -    "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"

Why was this moved to `udev != null`. Is that "codepath" even used anywhere in nixpkgs?
