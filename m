From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parquet-tools: init at 0.2.9
Date: Sat, 20 Nov 2021 10:07:44 +0000
Message-ID: <142562.rc753658729@nixpkgs.nixlore.dev>
In-Reply-To: <142562.rc748907820@nixpkgs.nixlore.dev>
References: <142562@nixpkgs.nixlore.dev> <142562.rc748907820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142562#discussion_r753658729
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5465,6 +5465,8 @@ in {
>  
>    parquet = callPackage ../development/python-modules/parquet { };
>  
> +  parquet-tools = callPackage ../development/python-modules/parquet-tools { };

Thanks! Fixing this now.
