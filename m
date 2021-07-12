From: "jwygoda" <jwygoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/litestream: init
Date: Mon, 12 Jul 2021 19:10:21 +0000
Message-ID: <129468.rc668186533@nixpkgs.nixlore.dev>
In-Reply-To: <129468.rc665821198@nixpkgs.nixlore.dev>
References: <129468@nixpkgs.nixlore.dev> <129468.rc665821198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129468#discussion_r668186533
X-GitHub-Login: jwygoda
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

`foo` was only an example. Flags may be added in future to litestream, users may want to use custom packages. I've seen this option in many services and find it quite useful.
