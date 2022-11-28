From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doc/rl-2211: cleanup
Date: Mon, 28 Nov 2022 13:38:23 +0000
Message-ID: <203391.rc1033553060@nixpkgs.nixlore.dev>
In-Reply-To: <203391.patch.07fe1b987bb6@nixpkgs.nixlore.dev>
References: <203391@nixpkgs.nixlore.dev> <203391.patch.07fe1b987bb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203391#discussion_r1033553060
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -1,14 +1,55 @@
> [...]
> +
> +  You may have to unset the `system` parameter in `lib.nixosSystem`, or similarly
> +  remove definitions of the `nixpkgs.{system,localSystem,crossSystem}` options.
> +
> +  Alternatively, you can remove the `hostPlatform` line and use NixOS like you
> +  would in NixOS 22.05 and earlier.
> +
> +- An image configuration and generator has been added for Linode images, largely based on the present GCE configuration and image.

```suggestion
- It is now possible to generate NixOS images targeting the Linode cloud provider. This is image is largely based on the present GCE configuration and image.
```
