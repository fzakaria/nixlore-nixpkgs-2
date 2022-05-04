From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] testers.testGraphical: add
Date: Wed, 04 May 2022 12:39:40 +0000
Message-ID: <156613.rc864780986@nixpkgs.nixlore.dev>
In-Reply-To: <156613.rc863846105@nixpkgs.nixlore.dev>
References: <156613@nixpkgs.nixlore.dev> <156613.rc863846105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156613#discussion_r864780986
X-GitHub-Login: Artturin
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

i merged it :smile:
