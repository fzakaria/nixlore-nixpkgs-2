From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/packetbeat: Add basic module for packetbeat
Date: Sat, 08 Aug 2020 12:53:18 +0000
Message-ID: <94862.rc467462277@nixpkgs.nixlore.dev>
In-Reply-To: <94862.rc467458849@nixpkgs.nixlore.dev>
References: <94862@nixpkgs.nixlore.dev> <94862.rc467458849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94862#discussion_r467462277
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/packetbeat.nix b/nixos/modules/services/logging/packetbeat.nix
> @@ -0,0 +1,185 @@
> [...]
> +        description = ''
> +          Configuration of how packetbeat should handle flows. See
> +          <link xlink:href='https://www.elastic.co/guide/en/beats/packetbeat/current/configuration-flows.html'/>
> +          for all available configuration options.
> +        '';
> +      };
> +
> +      configProtocols = mkOption {

Not impossible, its purely yaml it needs to generate, so a structured type would probably fit. As said in other comments, this was a quick way to getting it usable.
