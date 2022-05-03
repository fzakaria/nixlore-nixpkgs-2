From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] testers.testGraphical: add
Date: Tue, 03 May 2022 14:38:53 +0000
Message-ID: <156613.rc863852443@nixpkgs.nixlore.dev>
In-Reply-To: <156613.rc863846105@nixpkgs.nixlore.dev>
References: <156613@nixpkgs.nixlore.dev> <156613.rc863846105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156613#discussion_r863852443
X-GitHub-Login: Synthetica9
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

I agree! That's why this is a draft until #119942 is merged.
