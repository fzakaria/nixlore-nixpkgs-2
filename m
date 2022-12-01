From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchpatch2: init
Date: Thu, 01 Dec 2022 01:31:21 +0000
Message-ID: <182250.rc1036606738@nixpkgs.nixlore.dev>
In-Reply-To: <182250.rc926018755@nixpkgs.nixlore.dev>
References: <182250@nixpkgs.nixlore.dev> <182250.rc926018755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182250#discussion_r1036606738
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
> @@ -31,6 +31,7 @@ with pkgs;
>  
>    fetchurl = callPackages ../build-support/fetchurl/tests.nix { };
>    fetchpatch = callPackages ../build-support/fetchpatch/tests.nix { };
> +  fetchpatch2 = callPackages ../build-support/fetchpatch/tests.nix { fetchpatch = fetchpatch2; };

I think the current solution is decent. If we need something else, we can change it.
