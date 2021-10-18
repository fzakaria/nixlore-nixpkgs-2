From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial_4: remove
Date: Mon, 18 Oct 2021 17:49:40 +0000
Message-ID: <142102.rc731174995@nixpkgs.nixlore.dev>
In-Reply-To: <142102.patch.f824d27f664c@nixpkgs.nixlore.dev>
References: <142102@nixpkgs.nixlore.dev> <142102.patch.f824d27f664c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142102#discussion_r731174995
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26260,9 +26260,6 @@ with pkgs;
>      inherit (xorg) libX11 libXrandr;
>    };
>  
> -  mercurial_4 = callPackage ../applications/version-management/mercurial/4.9.nix {
> -    inherit (darwin.apple_sdk.frameworks) ApplicationServices;
> -  };

I think you're missing an alias on `pkgs/top-level/aliases.nix`.
