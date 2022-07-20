From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchpatch2: init
Date: Wed, 20 Jul 2022 20:18:48 +0000
Message-ID: <182250.rc926018755@nixpkgs.nixlore.dev>
In-Reply-To: <182250.patch.41877098f3ac@nixpkgs.nixlore.dev>
References: <182250@nixpkgs.nixlore.dev> <182250.patch.41877098f3ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182250#discussion_r926018755
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
> @@ -31,6 +31,7 @@ with pkgs;
>  
>    fetchurl = callPackages ../build-support/fetchurl/tests.nix { };
>    fetchpatch = callPackages ../build-support/fetchpatch/tests.nix { };
> +  fetchpatch2 = callPackages ../build-support/fetchpatch/tests.nix { fetchpatch = fetchpatch2; };

I think we should move this right into the test then we could also reduce the changes in all-packages.
