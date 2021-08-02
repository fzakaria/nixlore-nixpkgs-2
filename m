From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] UHK-agent: Support for Ultimate Hacking Keyboard udev-rules and configuration application
Date: Mon, 02 Aug 2021 18:49:57 +0000
Message-ID: <132420.rc681196071@nixpkgs.nixlore.dev>
In-Reply-To: <132420.patch.6d38891b42fe@nixpkgs.nixlore.dev>
References: <132420@nixpkgs.nixlore.dev> <132420.patch.6d38891b42fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132420#discussion_r681196071
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/uhk-agent/default.nix b/pkgs/os-specific/linux/uhk-agent/default.nix
> @@ -0,0 +1,47 @@
> +{ appimageTools, lib, fetchurl, polkit, udev }:
> +
> +# It is necessary to add this package to
> +# services.udev.packages = with pkgs; [
> +#   uhk-agent
> +# ];
> +# for the udev rules to be activated
> +# Credits: https://cloud.tissot.de/gitea/benneti/nixos/src/branch/main/pkgs/uhk-agent/default.nix

- [x] It's [MIT](https://cloud.tissot.de/gitea/benneti/nixos/src/branch/master/COPYING) licensed so we're good.
