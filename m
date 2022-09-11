From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hysteria: 1.2.0 -> 1.2.1
Date: Sun, 11 Sep 2022 15:21:53 +0000
Message-ID: <190684.rc967845835@nixpkgs.nixlore.dev>
In-Reply-To: <190684.rc967686073@nixpkgs.nixlore.dev>
References: <190684@nixpkgs.nixlore.dev> <190684.rc967686073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190684#discussion_r967845835
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hysteria/default.nix b/pkgs/tools/networking/hysteria/default.nix
> @@ -1,21 +1,32 @@
>  { lib
>  , fetchFromGitHub
> -, buildGoModule
> +, buildGo118Module
>  }:
> -buildGoModule rec {
> +buildGo118Module rec {

> > buildGoModule is an alias to buildGo118Module https://github.com/NixOS/nixpkgs/blob/8a810b1a1611e7deaafc7b1bded2976b2a6ee5c2/pkgs/top-level/all-packages.nix#L22367
> 
> But the only modification that caused build failed is `buildGoModule`, that's weird

And seems that some dependence reports require Go 1.18
