From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdt: init at 1.3.3
Date: Sat, 22 Aug 2020 23:40:46 +0000
Message-ID: <96038.rc475149534@nixpkgs.nixlore.dev>
In-Reply-To: <96038.patch.016dad9debb8@nixpkgs.nixlore.dev>
References: <96038@nixpkgs.nixlore.dev> <96038.patch.016dad9debb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96038#discussion_r475149534
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/hdt/default.nix b/pkgs/misc/hdt/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  phases = "unpackPhase patchPhase preConfigurePhases configurePhase buildPhase installPhase";
> +
> +  buildInputs = [ automake autoconf libtool zlib pkg-config serd ];
> +
> +  patchPhase = "patchShebangs ./autogen.sh";
> +
> +  preConfigurePhases = "./autogen.sh";

Drop this.
