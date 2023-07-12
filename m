From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegraf: 1.27.1 -> 1.27.2
Date: Wed, 12 Jul 2023 08:45:24 +0000
Message-ID: <242735.rc1260831387@nixpkgs.nixlore.dev>
In-Reply-To: <242735.rc1259494215@nixpkgs.nixlore.dev>
References: <242735@nixpkgs.nixlore.dev> <242735.rc1259494215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242735#discussion_r1260831387
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/telegraf/default.nix b/pkgs/servers/monitoring/telegraf/default.nix
> @@ -18,10 +18,10 @@ buildGoModule rec {
>      owner = "influxdata";
>      repo = "telegraf";
>      rev = "v${version}";
> -    sha256 = "sha256-P0E5/sFvrO58SG94cGatRFPWMwrBBrvxdckc0mUaFPE=";
> +    sha256 = "sha256-SkStt8PRWWkM01NrO4UTRVq84s3qlRrddl2vTxWsLME=";

I think we should maybe not to add this suggestion to every PR we have due to the noise. I think refactoring sha256 -> hash is better done semi-automatically and treewide.
