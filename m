From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fishPlugins: add sdkman-for-fish
Date: Thu, 20 Apr 2023 15:23:51 +0000
Message-ID: <227125.rc1172756968@nixpkgs.nixlore.dev>
In-Reply-To: <227125.patch.c49009648108@nixpkgs.nixlore.dev>
References: <227125@nixpkgs.nixlore.dev> <227125.patch.c49009648108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227125#discussion_r1172756968
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/sdkman-for-fish.nix b/pkgs/shells/fish/plugins/sdkman-for-fish.nix
> @@ -0,0 +1,20 @@
> +{ lib, buildFishPlugin, fetchFromGitHub }:
> +
> +buildFishPlugin rec {
> +  pname = "sdkman";

```suggestion
  pname = "sdkman-for-fish";
```
The `pname` should be the same as the upstream.
https://nixos.org/manual/nixpkgs/unstable/#sec-package-naming
