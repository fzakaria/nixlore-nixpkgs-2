From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rimgo: init at 1.2.0 & module
Date: Sat, 09 Sep 2023 15:22:18 +0000
Message-ID: <253548.rc1320590035@nixpkgs.nixlore.dev>
In-Reply-To: <253548.rc1320586821@nixpkgs.nixlore.dev>
References: <253548@nixpkgs.nixlore.dev> <253548.rc1320586821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253548#discussion_r1320590035
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rimgo.nix b/nixos/modules/services/web-apps/rimgo.nix
> @@ -0,0 +1,86 @@
> +{
> +  config,
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +with lib; let

should i replace the `with lib;` with an `inherit (lib) ...` to make the output more predictable?
