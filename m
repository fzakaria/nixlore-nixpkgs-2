From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bees: 0.6.2 -> 0.6.3
Date: Fri, 20 Nov 2020 22:45:59 +0000
Message-ID: <100257.rc528010313@nixpkgs.nixlore.dev>
In-Reply-To: <100257.rc503501531@nixpkgs.nixlore.dev>
References: <100257@nixpkgs.nixlore.dev> <100257.rc503501531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100257#discussion_r528010313
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bees/default.nix b/pkgs/tools/filesystems/bees/default.nix
> @@ -58,7 +55,7 @@ let
>  
>  in
>  
> -runCommand "bees-service-${version}" {

Yes. I dropped the version here in a separate commit. I'd rather drop it from the PR and keep version and hash outside of stdenv.mkDerivation, but both is perfectly fine for me.
