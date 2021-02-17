From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authy: init at 1.8.3
Date: Wed, 17 Feb 2021 05:18:32 +0000
Message-ID: <113307.rc577332144@nixpkgs.nixlore.dev>
In-Reply-To: <113307.rc577241804@nixpkgs.nixlore.dev>
References: <113307@nixpkgs.nixlore.dev> <113307.rc577241804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113307#discussion_r577332144
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/authy/default.nix b/pkgs/applications/misc/authy/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +    xorg.libXrender
> +    xorg.libXtst
> +    xorg.libxcb
> +  ];
> +
> +in
> +
> +stdenv.mkDerivation {

There are other people with other opinions but the default mkDerivation uses rec and if used in the default way it is not an anti pattern.
