From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] FusionInventory: 2.3.21 -> 2.6
Date: Thu, 29 Oct 2020 13:00:06 +0000
Message-ID: <102034.rc514238919@nixpkgs.nixlore.dev>
In-Reply-To: <102034.patch.1b95008611dc@nixpkgs.nixlore.dev>
References: <102034@nixpkgs.nixlore.dev> <102034.patch.1b95008611dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102034#discussion_r514238919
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
