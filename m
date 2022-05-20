From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] np2kai: Fix Darwin build
Date: Fri, 20 May 2022 23:33:48 +0000
Message-ID: <173739.rc878595928@nixpkgs.nixlore.dev>
In-Reply-To: <173739.rc878582256@nixpkgs.nixlore.dev>
References: <173739@nixpkgs.nixlore.dev> <173739.rc878582256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173739#discussion_r878595928
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/np2kai/default.nix b/pkgs/applications/emulators/np2kai/default.nix
> @@ -156,6 +156,9 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> +  # TODO Remove when bumping part rev22

Right, thanks. Fixed.
