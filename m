From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixes #19154 missing permissions for k3b
Date: Fri, 25 Mar 2022 10:29:20 +0000
Message-ID: <163883.rc835142481@nixpkgs.nixlore.dev>
In-Reply-To: <163883.patch.87b4440a6001@nixpkgs.nixlore.dev>
References: <163883@nixpkgs.nixlore.dev> <163883.patch.87b4440a6001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163883#discussion_r835142481
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/k3b.nix b/nixos/modules/programs/k3b.nix
> @@ -0,0 +1,33 @@
> [...]
> +      Adds setuid wrappers in /run/wrappers/bin for cdrdao and cdrecord.
> +
> +      These must be manually selected in the k3b configurations..programs tab.
> +
> +    '';
> +  };
> +  config.environment.systemPackages = with pkgs; [ k3b dvdplusrwtools cdrdao cdrkit ];
> +  config.security.wrappers = {

Please keep spacing subsystem to 2 spaces or level of indentation.
