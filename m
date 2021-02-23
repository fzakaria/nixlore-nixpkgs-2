From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catt: 0.11.0 -> 0.12.0
Date: Tue, 23 Feb 2021 09:30:46 +0000
Message-ID: <114026.rc580883940@nixpkgs.nixlore.dev>
In-Reply-To: <114026.rc580858640@nixpkgs.nixlore.dev>
References: <114026@nixpkgs.nixlore.dev> <114026.rc580858640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114026#discussion_r580883940
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/catt/default.nix b/pkgs/applications/video/catt/default.nix
> @@ -1,32 +1,26 @@
> [...]
> -        src = oldAttrs.src.override {
> -          inherit version;
> -          sha256 = "05f8r3b2pdqbl76hwi5sv2xdi1r7g9lgm69x8ja5g22mn7ysmghm";
> -        };
> -      });
> -    };
> -  };
> +with python3.pkgs;

When you do python3Packages.callPackages in all-packages.nix for this file, than you can just put all python packages into the arguments above.
