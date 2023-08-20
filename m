From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] etlegacy: fix and refactor
Date: Sun, 20 Aug 2023 16:00:30 +0000
Message-ID: <250249.rc1299399617@nixpkgs.nixlore.dev>
In-Reply-To: <250249.rc1299335374@nixpkgs.nixlore.dev>
References: <250249@nixpkgs.nixlore.dev> <250249.rc1299335374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250249#discussion_r1299399617
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/etlegacy/default.nix b/pkgs/games/etlegacy/default.nix
> @@ -1,138 +1,134 @@
> [...]
>  
> -    preBuild = ''
> -      # Required for build time to not be in 1980
> -      export SOURCE_DATE_EPOCH=$(date +%s)
> -      # This indicates the build was by a CI pipeline and prevents the resource
> -      # files from being flagged as 'dirty' due to potentially being custom built.
> -      export CI="true"
> -    '';

Fair enough, going to revert my change.
