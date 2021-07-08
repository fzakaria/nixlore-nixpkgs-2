From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nat: init at 2.1.14
Date: Thu, 08 Jul 2021 09:28:10 +0000
Message-ID: <129535.rc666026795@nixpkgs.nixlore.dev>
In-Reply-To: <129535.patch.5193632430e4@nixpkgs.nixlore.dev>
References: <129535@nixpkgs.nixlore.dev> <129535.patch.5193632430e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129535#discussion_r666026795
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32208,4 +32208,6 @@ in
>    zthrottle = callPackage ../tools/misc/zthrottle { };
>  
>    zktree = callPackage ../applications/misc/zktree {};
> +
> +  nat = callPackage ../tools/misc/nat { };

Please sort this entry, too.
