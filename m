From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep{,-core}: init at 0.103.0
Date: Wed, 13 Jul 2022 07:33:05 +0000
Message-ID: <179335.rc919743835@nixpkgs.nixlore.dev>
In-Reply-To: <179335.rc919738881@nixpkgs.nixlore.dev>
References: <179335@nixpkgs.nixlore.dev> <179335.rc919738881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179335#discussion_r919743835
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10437,6 +10437,12 @@ with pkgs;
>  
>    seexpr = callPackage ../development/compilers/seexpr { };
>  
> +  semgrep = python3.pkgs.callPackage ../tools/security/semgrep {
> +    inherit semgrep-core;

ah yeah. its already in all-packages so you're totally right.
