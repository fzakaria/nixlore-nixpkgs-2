From: "chessai" <chessai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init duckling service
Date: Mon, 26 Apr 2021 19:58:16 +0000
Message-ID: <119672.rc620606097@nixpkgs.nixlore.dev>
In-Reply-To: <119672.rc615243484@nixpkgs.nixlore.dev>
References: <119672@nixpkgs.nixlore.dev> <119672.rc615243484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119672#discussion_r620606097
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

I've seen this in a handful of other service configurations, though /var/log may be better than /var/lib
