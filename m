From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] testers.testGraphical: add
Date: Tue, 03 May 2022 14:32:39 +0000
Message-ID: <156613.rc863846105@nixpkgs.nixlore.dev>
In-Reply-To: <156613.patch.d28eff6e25b3@nixpkgs.nixlore.dev>
References: <156613@nixpkgs.nixlore.dev> <156613.patch.d28eff6e25b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156613#discussion_r863846105
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/audacity/default.nix b/pkgs/applications/audio/audacity/default.nix
> @@ -76,7 +77,7 @@ let
>    });
>  
>  in
> -stdenv.mkDerivation rec {
> +let self = stdenv.mkDerivation rec {

that looks really messy. it would be elegant to not have to write the package name again, but adding these 2 lines makes the whole package definition harder to read and more scary to new contributors
