From: "chessai" <chessai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init duckling service
Date: Tue, 27 Apr 2021 16:54:05 +0000
Message-ID: <119672.rc621411493@nixpkgs.nixlore.dev>
In-Reply-To: <119672.rc615243484@nixpkgs.nixlore.dev>
References: <119672@nixpkgs.nixlore.dev> <119672.rc615243484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119672#discussion_r621411493
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/duckling.nix b/nixos/modules/services/misc/duckling.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  port = cfg.port;
> +in {
> +  options = {
> +    services.duckling = {
> +      enable = mkEnableOption "duckling";
> +
> +      dataDir = mkOption {

Removed due to DynamicUser changes
