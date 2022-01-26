From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix: 2.5.1 -> 2.6.0
Date: Wed, 26 Jan 2022 19:01:12 +0000
Message-ID: <156648.rc792950863@nixpkgs.nixlore.dev>
In-Reply-To: <156648.rc792494184@nixpkgs.nixlore.dev>
References: <156648@nixpkgs.nixlore.dev> <156648.rc792494184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156648#discussion_r792950863
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -225,79 +225,71 @@ common =
>      sha256 = "sha256-SPnam4xNIjbMgnq6IP1AaM1V62X0yZNo4DEVmI8sHOo=";
>    };
>  
> -in rec {
> +  buildNix =

Yeah, I'm revisiting this in #156663
