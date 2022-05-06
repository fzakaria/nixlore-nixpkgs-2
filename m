From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vis: add tre to buildInputs
Date: Fri, 06 May 2022 16:14:25 +0000
Message-ID: <169175.rc866978970@nixpkgs.nixlore.dev>
In-Reply-To: <169175.patch.8a9a91025595@nixpkgs.nixlore.dev>
References: <169175@nixpkgs.nixlore.dev> <169175.patch.8a9a91025595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169175#discussion_r866978970
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vis/default.nix b/pkgs/applications/editors/vis/default.nix
> @@ -33,28 +35,28 @@ stdenv.mkDerivation rec {
>    '';
>  
>    postInstall = ''
> -    mkdir -p "$out/share/applications"
> -    cp $desktopItem/share/applications/* $out/share/applications
>      echo wrapping $out/bin/vis with runtime environment

That echo can be removed.
