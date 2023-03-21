From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Draft for overlays using flake.nix `outputs.flakeModule`
Date: Tue, 21 Mar 2023 23:52:45 +0000
Message-ID: <222155.rc1144097102@nixpkgs.nixlore.dev>
In-Reply-To: <222155.rc1144096479@nixpkgs.nixlore.dev>
References: <222155@nixpkgs.nixlore.dev> <222155.rc1144096479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222155#discussion_r1144097102
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flakeModule.nix b/flakeModule.nix
> @@ -0,0 +1,51 @@
> +{ lib, config, system, ... }:
> +let
> +  inherit (lib) mkOption types;
> +
> +  nixpkgsOverlaySubmodule = types.mkOptionType {

```suggestion
  nixpkgsOverlayType = types.mkOptionType {
```

Just a type, not really a submodule. Confused me for a sec when I read it below.
