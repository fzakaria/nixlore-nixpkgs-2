From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlroots_0_13: drop
Date: Sat, 26 Jun 2021 17:02:22 +0000
Message-ID: <128220.rc659192816@nixpkgs.nixlore.dev>
In-Reply-To: <128220.patch.da5f8ac977b8@nixpkgs.nixlore.dev>
References: <128220@nixpkgs.nixlore.dev> <128220.patch.da5f8ac977b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128220#discussion_r659192816
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24575,7 +24575,6 @@ in
>    };
>  
>    wlroots_0_12 = callPackage ../development/libraries/wlroots/0.12.nix {};
> -  wlroots_0_13 = callPackage ../development/libraries/wlroots/0.13.nix {};

Maybe an alias should have been added for this.
