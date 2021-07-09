From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/litestream: init
Date: Fri, 09 Jul 2021 16:06:10 +0000
Message-ID: <129468.rc667059616@nixpkgs.nixlore.dev>
In-Reply-To: <129468.rc665821198@nixpkgs.nixlore.dev>
References: <129468@nixpkgs.nixlore.dev> <129468.rc665821198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129468#discussion_r667059616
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

I don't see a `foo` flag... https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/database/litestream/default.nix

In fact there isn't really anything to override, is there?
