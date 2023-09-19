From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Tue, 19 Sep 2023 08:02:16 +0000
Message-ID: <249464.rc1329729827@nixpkgs.nixlore.dev>
In-Reply-To: <249464.rc1313469835@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev> <249464.rc1313469835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1329729827
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39470,6 +39470,8 @@ with pkgs;
>      with3d = false;
>    };
>  
> +  kicadPackages = recurseIntoAttrs (callPackage ../applications/science/electronics/kicad/packages {});

No problem! It seems like this is resolved, please reopen if there's anything more to do here.
