From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman: 9.1.4 -> 9.2.0
Date: Tue, 30 Nov 2021 11:09:52 +0000
Message-ID: <147845.rc759172668@nixpkgs.nixlore.dev>
In-Reply-To: <147845.rc759080409@nixpkgs.nixlore.dev>
References: <147845@nixpkgs.nixlore.dev> <147845.rc759080409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147845#discussion_r759172668
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
> @@ -84,9 +117,7 @@ stdenv.mkDerivation rec {
>      mkdir -p $iconSizeDir
>      ln -s $out/share/postman/resources/app/assets/icon.png $iconRootDir/postman.png
>      ln -s $out/share/postman/resources/app/assets/icon.png $iconSizeDir/postman.png
> -  '';
>  
> -  postFixup = ''

Ah, I see. That makes sense. Done in c9f600133359df813f45da4fdd413d4392caedfd .
