From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegraf: 1.27.1 -> 1.27.2
Date: Tue, 11 Jul 2023 23:13:30 +0000
Message-ID: <242735.rc1260374913@nixpkgs.nixlore.dev>
In-Reply-To: <242735.rc1259494215@nixpkgs.nixlore.dev>
References: <242735@nixpkgs.nixlore.dev> <242735.rc1259494215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242735#discussion_r1260374913
X-GitHub-Login: drupol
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

I understand that this change request is not mandatory in the PR, but a simple message would have been more than welcome before merging.
