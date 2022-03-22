From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Tue, 22 Mar 2022 10:25:57 +0000
Message-ID: <164943.rc832009452@nixpkgs.nixlore.dev>
In-Reply-To: <164943.rc831185970@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.rc831185970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r832009452
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -0,0 +1,366 @@
> [...]
> +
> +    sockets = mkOption {
> +      default = {};
> +      type = systemdUtils.types.sockets;
> +      description = "Definition of systemd socket units.";
> +    };
> +
> +    timers = mkOption {

It's the kind of thing that costs nothing to have and who knows what kinds of uses someone might come up with.
