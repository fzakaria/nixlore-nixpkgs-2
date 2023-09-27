From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender: enable path guiding support; openpgl: init at 0.5.0
Date: Wed, 27 Sep 2023 01:41:30 +0000
Message-ID: <256760.rc1337939411@nixpkgs.nixlore.dev>
In-Reply-To: <256760.rc1334939760@nixpkgs.nixlore.dev>
References: <256760@nixpkgs.nixlore.dev> <256760.rc1334939760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256760#discussion_r1337939411
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24560,6 +24560,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) PCSC;
>    };
>  
> +  openpgl = callPackage ../development/libraries/openpgl { };

It doesn’t need the newer tbb anyway, so I just changed it to use the “regular” tbb drv. Rebased, rebuilt, re-tested and force-pushed.
