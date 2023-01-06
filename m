From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xastir: add support for ax25 interfaces
Date: Fri, 06 Jan 2023 16:01:14 +0000
Message-ID: <207571.rc1063561821@nixpkgs.nixlore.dev>
In-Reply-To: <207571.patch.fcc5799d0e02@nixpkgs.nixlore.dev>
References: <207571@nixpkgs.nixlore.dev> <207571.patch.fcc5799d0e02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207571#discussion_r1063561821
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -106,3 +106,5 @@ In addition to numerous new and upgraded packages, this release has the followin
>  - The `unifi-poller` package and corresponding NixOS module have been renamed to `unpoller` to match upstream.
>  
>  - The new option `services.tailscale.useRoutingFeatures` controls various settings for using Tailscale features like exit nodes and subnet routers. If you wish to use your machine as an exit node, you can set this setting to `server`, otherwise if you wish to use an exit node you can set this setting to `client`. The strict RPF warning has been removed as the RPF will be loosened automatically based on the value of this setting.
> +
> +- [Xastir](https://xastir.org/index.php/Main_Page) can now access AX.25 interfaces via the `libax25` package.

New entries should not be added first or last to prevent merge conflicts. They get sorted before the release.
