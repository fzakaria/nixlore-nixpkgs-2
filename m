From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Fix broken desktop files and mark packages as broken
Date: Thu, 15 Oct 2020 10:40:03 +0000
Message-ID: <100532.rc505441050@nixpkgs.nixlore.dev>
In-Reply-To: <100532.rc505164275@nixpkgs.nixlore.dev>
References: <100532@nixpkgs.nixlore.dev> <100532.rc505164275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100532#discussion_r505441050
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/sage.nix b/pkgs/applications/science/math/sage/sage.nix
> @@ -61,6 +61,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    meta = with stdenv.lib; {
> +    broken = true;

Will do.
