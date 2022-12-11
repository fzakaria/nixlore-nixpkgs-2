From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: Add `useRoutingFeatures` option
Date: Sun, 11 Dec 2022 11:57:16 +0000
Message-ID: <201119.rc1045220562@nixpkgs.nixlore.dev>
In-Reply-To: <201119.rc1037123185@nixpkgs.nixlore.dev>
References: <201119@nixpkgs.nixlore.dev> <201119.rc1037123185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201119#discussion_r1045220562
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -75,6 +81,13 @@ in {
>        stopIfChanged = false;
>      };
>  
> +    boot.kernel.sysctl = mkIf (cfg.useRoutingFeatures == "server" || cfg.useRoutingFeatures == "both") {

Updated :+1:
