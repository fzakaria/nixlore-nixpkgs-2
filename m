From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/litestream: init
Date: Thu, 08 Jul 2021 02:15:26 +0000
Message-ID: <129468.rc665821198@nixpkgs.nixlore.dev>
In-Reply-To: <129468.r701583085@nixpkgs.nixlore.dev>
References: <129468@nixpkgs.nixlore.dev> <129468.r701583085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129468#discussion_r665821198
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/litestream.nix b/nixos/modules/services/network-filesystems/litestream.nix
> @@ -0,0 +1,57 @@
> [...]
> +let
> +  cfg = config.services.litestream;
> +in
> +{
> +  options.services.litestream = {
> +    enable = mkEnableOption "litestream";
> +
> +    package = mkOption {

Is there any other possible value here?
