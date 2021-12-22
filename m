From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] collectd: validate config at build time
Date: Wed, 22 Dec 2021 18:45:27 +0000
Message-ID: <151765.rc774095848@nixpkgs.nixlore.dev>
In-Reply-To: <151765.rc773982648@nixpkgs.nixlore.dev>
References: <151765@nixpkgs.nixlore.dev> <151765.rc773982648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151765#discussion_r774095848
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/collectd.nix b/nixos/modules/services/monitoring/collectd.nix
> @@ -43,6 +52,16 @@ in {
>    options.services.collectd = with types; {
>      enable = mkEnableOption "collectd agent";
>  
> +    validateConfig = mkOption {
> +      default = true;

I have had inconsistent reviews on similar PRs in the past, so let's leave it as is unless someone has a strong opinion.
