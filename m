From: "cyplo" <cyplo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindforger: 1.48.2 -> 1.52.0
Date: Tue, 29 Dec 2020 19:54:20 +0000
Message-ID: <106741.rc549828327@nixpkgs.nixlore.dev>
In-Reply-To: <106741.rc549791230@nixpkgs.nixlore.dev>
References: <106741@nixpkgs.nixlore.dev> <106741.rc549791230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106741#discussion_r549828327
X-GitHub-Login: cyplo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/mindforger/default.nix b/pkgs/applications/editors/mindforger/default.nix
> @@ -1,35 +1,37 @@
> [...]
> -  buildInputs = [ qtbase qtwebkit ] ;
> +  nativeBuildInputs = [ qmake wrapGAppsHook ] ;
> +  buildInputs = [ qtbase qtwebkit cmark-gfm ] ;
>  
>    doCheck = true;
>  
> -  enableParallelBuilding = true ;
> +  prePatch= ''

let me try
