From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] vulkan-sdk: 1.3.254 -> 1.3.257
Date: Fri, 21 Jul 2023 14:33:23 +0000
Message-ID: <243780.rc1270747593@nixpkgs.nixlore.dev>
In-Reply-To: <243780.rc1265573686@nixpkgs.nixlore.dev>
References: <243780@nixpkgs.nixlore.dev> <243780.rc1265573686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243780#discussion_r1270747593
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vulkan-validation-layers/default.nix b/pkgs/development/tools/vulkan-validation-layers/default.nix
> @@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
>      owner = "KhronosGroup";
>      repo = "Vulkan-ValidationLayers";
>      rev = "v${version}";
> -    hash = "sha256-hh/lCXSKq8xmygVsFFOGu79DvBvBPcc1l1e5wQskK7M=";
> +    hash = "sha256-YsFhSgL/2YPq0Cbs9rFWzUf17UCfwrqLnhx7AmNNR1M=";

> The tag in question does not seem to exist.

Gosh you are right, they removed the branches, and it's basically impossible to have (cleanly) updated versions of all the components as some of them depend on specific unreleased commits. 
Originally I got the commits (and from them the branches from this file) https://github.com/KhronosGroup/Vulkan-ValidationLayers/blob/v1.3.257/scripts/known_good.json
