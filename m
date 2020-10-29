From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] FusionInventory: 2.3.21 -> 2.5.2
Date: Thu, 29 Oct 2020 13:00:34 +0000
Message-ID: <102035.rc514239199@nixpkgs.nixlore.dev>
In-Reply-To: <102035.patch.3b1f70558b78@nixpkgs.nixlore.dev>
References: <102035@nixpkgs.nixlore.dev> <102035.patch.3b1f70558b78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102035#discussion_r514239199
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/fusion-inventory/default.nix b/pkgs/servers/monitoring/fusion-inventory/default.nix
> @@ -68,6 +54,8 @@ perlPackages.buildPerlPackage rec {
>      XMLTreePP
>    ];
>  
> +  doCheck = false;

Can you add a comment why the tests are disabled?

Also it would be good if we first merge this into master and then backport.
