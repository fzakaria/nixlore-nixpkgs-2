From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hercules-ci-agent: init
Date: Thu, 06 Aug 2020 23:05:48 +0000
Message-ID: <94804.rc466731770@nixpkgs.nixlore.dev>
In-Reply-To: <94804@nixpkgs.nixlore.dev>
References: <94804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94804#discussion_r466731770
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hercules-ci-agent/gc.nix b/nixos/modules/services/continuous-integration/hercules-ci-agent/gc.nix
> @@ -0,0 +1,24 @@
> [...]
> +let
> +
> +  inherit (lib) types mkIf mkOption;
> +  cfg = config.services.hercules-ci-agent;
> +
> +in
> +{
> +  options.services.hercules-ci-agent = {

This is not specific to hercules-ci-agent at all - it only enables some `nix.gc` options. If you you feel like more options are needed there, please add them directly to the `nix.gc` namespace.
