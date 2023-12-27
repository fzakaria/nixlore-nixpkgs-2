From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: remove
Date: Wed, 27 Dec 2023 12:45:20 +0000
Message-ID: <258039.rc1437019969@nixpkgs.nixlore.dev>
In-Reply-To: <258039.patch.d50bb38f713e@nixpkgs.nixlore.dev>
References: <258039@nixpkgs.nixlore.dev> <258039.patch.d50bb38f713e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258039#discussion_r1437019969
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27879,7 +27879,7 @@ with pkgs;
>  
>    cpustat = callPackage ../os-specific/linux/cpustat { };
>  
> -  cockroachdb = callPackage ../servers/sql/cockroachdb { };
> +  cockroachdb = cockroachdb-bin;

I think this should be done in aliases.nix
