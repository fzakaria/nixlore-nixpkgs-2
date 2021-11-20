From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dico: fix cross-compilation
Date: Sat, 20 Nov 2021 18:41:06 +0000
Message-ID: <146556.rc753702097@nixpkgs.nixlore.dev>
In-Reply-To: <146556.patch.a5f19b5fa81b@nixpkgs.nixlore.dev>
References: <146556@nixpkgs.nixlore.dev> <146556.patch.a5f19b5fa81b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146556#discussion_r753702097
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dico/default.nix b/pkgs/servers/dico/default.nix
> @@ -12,8 +12,10 @@ stdenv.mkDerivation rec {
>  
>    hardeningDisable = [ "format" ];
>  
> +  nativeBuildInputs = [ groff ];

Please set strictDeps if possible.
