From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doc/rl-2211: cleanup
Date: Wed, 30 Nov 2022 16:46:03 +0000
Message-ID: <203391.rc1036210841@nixpkgs.nixlore.dev>
In-Reply-To: <203391.patch.07fe1b987bb6@nixpkgs.nixlore.dev>
References: <203391@nixpkgs.nixlore.dev> <203391.patch.07fe1b987bb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203391#discussion_r1036210841
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -1,27 +1,53 @@
> [...]
> +
> +  More context in this [issue](https://github.com/NixOS/nixpkgs/issues/135888).
> +
> +  Help us test the new implementation by setting `services.nscd.enableNsncd` to `true`.
> +
> +  We plan to use `nsncd` by default in NixOS 23.05.
> +
> +- Linode cloud images are now supported by importing `${modulesPath}/virtualisation/linode-image.nix` and accessing `system.build.linodeImage` on the output.

These instructions aren't clear enough, I fear.

When I was going over this section, I concluded that there's no succulent way to provide instructions to build an image...
