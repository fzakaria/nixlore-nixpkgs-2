From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/packetbeat: Add basic module for packetbeat
Date: Sat, 08 Aug 2020 12:51:34 +0000
Message-ID: <94862.rc467462147@nixpkgs.nixlore.dev>
In-Reply-To: <94862.rc467458614@nixpkgs.nixlore.dev>
References: <94862@nixpkgs.nixlore.dev> <94862.rc467458614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94862#discussion_r467462147
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/packetbeat.nix b/nixos/modules/services/logging/packetbeat.nix
> @@ -0,0 +1,185 @@
> [...]
> +        description = ''
> +          Directory below <literal>/var/lib/</literal> to store packetbeat's
> +          own logs and other data. This directory will be created automatically
> +          using systemd's StateDirectory mechanism.
> +        '';
> +      };
> +
> +      configFlows = mkOption {

It is just yaml, this was a quick way of getting the module usable. My plan was to first get something usable, then refactor it to be smart too.
