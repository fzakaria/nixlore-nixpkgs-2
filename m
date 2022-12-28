From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cloudflared: fix invalid systemd unit, required options with defaults
Date: Wed, 28 Dec 2022 20:41:24 +0000
Message-ID: <206674.rc1058577407@nixpkgs.nixlore.dev>
In-Reply-To: <206674.patch.4c365aa9fc88@nixpkgs.nixlore.dev>
References: <206674@nixpkgs.nixlore.dev> <206674.patch.4c365aa9fc88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206674#discussion_r1058577407
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
> @@ -263,7 +259,7 @@ in
>        mapAttrs'
>          (name: tunnel:
>            nameValuePair "cloudflared-tunnel-${name}" ({
> -            description = lib.mdDoc "Cloudflare tunnel '${name}' target";

Good catch.
