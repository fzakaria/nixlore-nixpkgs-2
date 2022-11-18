From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.parcel: fix
Date: Fri, 18 Nov 2022 08:10:34 +0000
Message-ID: <184901.rc1026130800@nixpkgs.nixlore.dev>
In-Reply-To: <184901.patch.86fd054fc68d@nixpkgs.nixlore.dev>
References: <184901@nixpkgs.nixlore.dev> <184901.patch.86fd054fc68d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184901#discussion_r1026130800
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
> @@ -309,7 +309,10 @@ final: prev: {
>    };
>  
>    parcel = prev.parcel.override {
> -    buildInputs = [ final.node-gyp-build ];
> +    buildInputs = [

Isn't this supposed to be nativeBuildInputs?
