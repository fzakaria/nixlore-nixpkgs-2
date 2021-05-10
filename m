From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freeswitch: 1.10.5 > 1.10.6
Date: Mon, 10 May 2021 17:34:40 +0000
Message-ID: <122445.rc629546132@nixpkgs.nixlore.dev>
In-Reply-To: <122445.patch.ef32c9e3b83c@nixpkgs.nixlore.dev>
References: <122445@nixpkgs.nixlore.dev> <122445.patch.ef32c9e3b83c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122445#discussion_r629546132
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sip/freeswitch/default.nix b/pkgs/servers/sip/freeswitch/default.nix
> @@ -117,10 +110,10 @@ stdenv.mkDerivation rec {
>      done
>    '';
>  
> -  nativeBuildInputs = [ pkg-config autoreconfHook ];
> +  nativeBuildInputs = [ pkg-config autoreconfHook perl which yasm ];

Can we enable strictDeps?
