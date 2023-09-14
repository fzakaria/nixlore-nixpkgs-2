From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] systemd: 253.5 -> 254.3
Date: Thu, 14 Sep 2023 18:54:27 +0000
Message-ID: <243242.rc1326394697@nixpkgs.nixlore.dev>
In-Reply-To: <243242.rc1326184068@nixpkgs.nixlore.dev>
References: <243242@nixpkgs.nixlore.dev> <243242.rc1326184068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243242#discussion_r1326394697
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -371,7 +368,7 @@ stdenv.mkDerivation (finalAttrs: {
>    # when cross-compiling.
>    + ''
>      shopt -s extglob
> -    patchShebangs tools test src/!(rpm|kernel-install|ukify) src/kernel-install/test-kernel-install.sh
> +    patchShebangs tools test src/!(rpm|ukify) src/kernel-install/test-kernel-install.sh

Thank you @alyssais for the ping and sorry for the random drop
