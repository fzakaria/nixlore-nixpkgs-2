From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] persistent-evdev: init at unstable-2022-01-14
Date: Fri, 15 Apr 2022 06:21:01 +0000
Message-ID: <163226.rc851084091@nixpkgs.nixlore.dev>
In-Reply-To: <163226.patch.3f1ec25f902b@nixpkgs.nixlore.dev>
References: <163226@nixpkgs.nixlore.dev> <163226.patch.3f1ec25f902b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163226#discussion_r851084091
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/persistent-evdev.nix b/nixos/modules/services/misc/persistent-evdev.nix
> @@ -0,0 +1,73 @@
> [...]
> +        A set of virtual proxy device labels with backing physical device ids.
> +
> +        Physical devices should already exist in /dev/input/by-id/.  Proxy devices will be created
> +        with a "uinput-" prefix.
> +
> +        See https://github.com/aiberia/persistent-evdev#example-usage-with-libvirt for example
> +        usage of virtual devices with libvirt.  Remember to add uinput-* devices to the qemu
> +        cgroup_device_acl list (nixos: virtualisation.libvirtd.qemu.verbatimConfig).

this is a docbook text, so links and paragraphs will have to use docbook formatting to show up in the manuals as you intended them to.
