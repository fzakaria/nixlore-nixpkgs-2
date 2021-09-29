From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mongodb to 4.4/5.0
Date: Wed, 29 Sep 2021 02:09:54 +0000
Message-ID: <137939.rc718094458@nixpkgs.nixlore.dev>
In-Reply-To: <137939.r766131656@nixpkgs.nixlore.dev>
References: <137939@nixpkgs.nixlore.dev> <137939.r766131656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137939#discussion_r718094458
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -120,7 +120,7 @@ stdenv.mkDerivation {
>  
>    inherit src version;
>  
> -  patchFlags = [ ];
> +  patchFlags = [];

Unrelated.
