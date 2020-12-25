From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.19.1 -> 3.19.2
Date: Fri, 25 Dec 2020 17:05:45 +0000
Message-ID: <107581.rc548893488@nixpkgs.nixlore.dev>
In-Reply-To: <107581.patch.dfb2a526e34e@nixpkgs.nixlore.dev>
References: <107581@nixpkgs.nixlore.dev> <107581.patch.dfb2a526e34e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107581#discussion_r548893488
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
> @@ -38,12 +38,6 @@ stdenv.mkDerivation rec {
>      # Derived from https://github.com/libuv/libuv/commit/1a5d4f08238dd532c3718e210078de1186a5920d
>      ./libuv-application-services.patch
>  
> -    # Fix namelink failures, can be removed in 3.19.2+
> -    (fetchpatch {

I think this can be removed from inputs again.
