From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Thu, 28 Sep 2023 08:02:27 +0000
Message-ID: <247766.rc1339699738@nixpkgs.nixlore.dev>
In-Reply-To: <247766.rc1336402049@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev> <247766.rc1336402049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#discussion_r1339699738
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cairo/default.nix b/pkgs/development/libraries/cairo/default.nix
> @@ -1,171 +1,121 @@
> [...]
> +    (lib.mesonEnable "xcb" xcbSupport)
> +  ] ++ (
> +    # The meson-cc-tests/ipc_rmid_deferred_release.c test program
> +    # won't do its job when cross compiling.
> +    let
> +      crossFile = writeText "cross-file.conf" ''
> +        [properties]
> +        ipc_rmid_deferred_release = 'false'

Maybe it will help to keep one open as a draft with a comment 😄
