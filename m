From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS: services.{openiscsi, target}, boot.iscsi-initiator: init
Date: Tue, 09 Mar 2021 20:48:29 +0000
Message-ID: <115590.rc590708333@nixpkgs.nixlore.dev>
In-Reply-To: <115590.patch.47598c476ad8@nixpkgs.nixlore.dev>
References: <115590@nixpkgs.nixlore.dev> <115590.patch.47598c476ad8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115590#discussion_r590708333
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iscsi/root-initiator.nix b/nixos/modules/services/networking/iscsi/root-initiator.nix
> @@ -0,0 +1,136 @@
> [...]
> +    networking.useDHCP = false; # Required to set useNetworkd = true
> +
> +    boot.initrd = {
> +      network.enable = true;
> +
> +      # By default, the stage-1 disables the network and resets the interfaces
> +      # on startup. Since our startup disks are on the network, we can't let
> +      # the network notwork.

```suggestion
      # the network not work.
```
