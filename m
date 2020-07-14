From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: added navidrome module
Date: Tue, 14 Jul 2020 22:10:45 +0000
Message-ID: <92621.rc454674906@nixpkgs.nixlore.dev>
In-Reply-To: <92621.rc454182114@nixpkgs.nixlore.dev>
References: <92621@nixpkgs.nixlore.dev> <92621.rc454182114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92621#discussion_r454674906
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/navidrome.nix b/nixos/modules/services/misc/navidrome.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +    services.navidrome = {
> +      enable = mkEnableOption "Enable Navidrome music server and streamer";
> +
> +      settings = lib.mkOption {
> +        type = types.attrs;
> +        default = {};
> +        example = {

Didn't know, now I did as you say. I also tried to build the manual and it looks nice.
