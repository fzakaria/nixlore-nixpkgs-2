From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial_4: remove
Date: Mon, 18 Oct 2021 17:50:36 +0000
Message-ID: <142102.rc731175595@nixpkgs.nixlore.dev>
In-Reply-To: <142102.rc731174995@nixpkgs.nixlore.dev>
References: <142102@nixpkgs.nixlore.dev> <142102.rc731174995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142102#discussion_r731175595
X-GitHub-Login: fabianhjr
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

Ah, right amending.
