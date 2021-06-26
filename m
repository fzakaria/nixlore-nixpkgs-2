From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlroots_0_13: drop
Date: Sat, 26 Jun 2021 17:06:46 +0000
Message-ID: <128220.rc659193235@nixpkgs.nixlore.dev>
In-Reply-To: <128220.rc659192816@nixpkgs.nixlore.dev>
References: <128220@nixpkgs.nixlore.dev> <128220.rc659192816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128220#discussion_r659193235
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24575,7 +24575,6 @@ in
>    };
>  
>    wlroots_0_12 = callPackage ../development/libraries/wlroots/0.12.nix {};
> -  wlroots_0_13 = callPackage ../development/libraries/wlroots/0.13.nix {};

We've added it just a few days ago to ease the transition to wlroots 0.14 so no one should depend on it (it was basically a deprecated alias from the beginning but AFAIK we don't have a way to mark it as such if packages in Nixpkgs still depend on it). Anyway, in this case it should be fine.
