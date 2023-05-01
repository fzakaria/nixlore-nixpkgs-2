From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] birdwatcher: init at 2.2.4, alice-lg: init at 6.0.0, nixos/birdwatcher: init, nixos/alice-lg: init
Date: Mon, 01 May 2023 16:17:13 +0000
Message-ID: <226830.rc1181691639@nixpkgs.nixlore.dev>
In-Reply-To: <226830.rc1173655921@nixpkgs.nixlore.dev>
References: <226830@nixpkgs.nixlore.dev> <226830.rc1173655921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226830#discussion_r1181691639
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/alice-lg.nix b/nixos/modules/services/networking/alice-lg.nix
> @@ -0,0 +1,108 @@
> [...]
> +let
> +  cfg = config.services.alice-lg;
> +  settingsFormat = pkgs.formats.ini { };
> +in
> +{
> +  options = {
> +    services.alice-lg = {
> +      package = mkOption {

Changed it anyways, shouldn't really matter
