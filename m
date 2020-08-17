From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hercules-ci-agent: init
Date: Mon, 17 Aug 2020 04:05:00 +0000
Message-ID: <94804.rc471220946@nixpkgs.nixlore.dev>
In-Reply-To: <94804.rc466731770@nixpkgs.nixlore.dev>
References: <94804@nixpkgs.nixlore.dev> <94804.rc466731770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94804#discussion_r471220946
X-GitHub-Login: roberth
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

It's potentially useful for all NixOS users, but I'm not convinced that this should be the blessed implementation.
I've removed it.
