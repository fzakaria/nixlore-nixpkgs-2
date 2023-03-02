From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fwupd: 1.8.10 -> 1.8.12
Date: Thu, 02 Mar 2023 15:04:51 +0000
Message-ID: <218459.rc1123246120@nixpkgs.nixlore.dev>
In-Reply-To: <218459.rc1123231521@nixpkgs.nixlore.dev>
References: <218459@nixpkgs.nixlore.dev> <218459.rc1123231521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218459#discussion_r1123246120
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
> @@ -103,266 +111,282 @@ let
> [...]
> -    src = fetchurl {
> -      url = "https://people.freedesktop.org/~hughsient/releases/fwupd-${version}.tar.xz";
> -      hash = "sha256-vvNUidNdhW9xeksjEVnkIR7CZ4oBQizZJRMFtZUq6Ow=";
>      };
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "fwupd";
> +  version = "1.8.10";

How did that happen? I guess the pr was wrongly rebased
