From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rauc: update build system to use meson
Date: Mon, 13 Mar 2023 06:27:59 +0000
Message-ID: <219935.rc1133485773@nixpkgs.nixlore.dev>
In-Reply-To: <219935.rc1133279349@nixpkgs.nixlore.dev>
References: <219935@nixpkgs.nixlore.dev> <219935.rc1133279349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219935#discussion_r1133485773
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rauc/default.nix b/pkgs/tools/misc/rauc/default.nix
> @@ -1,14 +1,19 @@
> [...]
>  , lib
>  , nix-update-script
>  , openssl
>  , pkg-config
>  , stdenv
> +, meson
> +, ninja
> +, utillinux

Fixed.
