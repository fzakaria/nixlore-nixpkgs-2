From: "NukaDuka" <NukaDuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karma: init at 0.108
Date: Sun, 09 Oct 2022 17:30:55 +0000
Message-ID: <191922.rc990816398@nixpkgs.nixlore.dev>
In-Reply-To: <191922.rc990790038@nixpkgs.nixlore.dev>
References: <191922@nixpkgs.nixlore.dev> <191922.rc990790038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191922#discussion_r990816398
X-GitHub-Login: NukaDuka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/karma.nix b/nixos/modules/services/monitoring/karma.nix
> @@ -0,0 +1,124 @@
> [...]
> +with lib;
> +let
> +  cfg = config.services.karma;
> +  yaml = pkgs.formats.yaml { };
> +in
> +{
> +  options.services.karma = {
> +    enable = mkEnableOption (mdDoc "the Karma dashboard service.");

Didn't know that, pushed the change
