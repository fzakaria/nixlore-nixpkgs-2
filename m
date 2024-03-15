From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: remove
Date: Fri, 15 Mar 2024 14:24:13 +0000
Message-ID: <258039.rc1526369549@nixpkgs.nixlore.dev>
In-Reply-To: <258039.rc1437019969@nixpkgs.nixlore.dev>
References: <258039@nixpkgs.nixlore.dev> <258039.rc1437019969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258039#discussion_r1526369549
X-GitHub-Login: aaronjheng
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

Changed my mind. Just remove it.
