From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tautulli: 2.2.4 -> 2.6.1
Date: Mon, 23 Nov 2020 14:33:37 +0000
Message-ID: <100518.rc528745255@nixpkgs.nixlore.dev>
In-Reply-To: <100518.patch.7376de608bf3@nixpkgs.nixlore.dev>
References: <100518@nixpkgs.nixlore.dev> <100518.patch.7376de608bf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100518#discussion_r528745255
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6493,7 +6493,7 @@ in
>  
>    tab = callPackage ../tools/text/tab { };
>  
> -  tautulli = callPackage ../servers/tautulli { python = python2; };
> +  tautulli = callPackage ../servers/tautulli { python = python3; };

Can we just pass in python3?
