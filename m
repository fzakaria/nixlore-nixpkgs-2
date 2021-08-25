From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {livesplit-core,redtimer}: init
Date: Wed, 25 Aug 2021 13:59:35 +0000
Message-ID: <135479.rc695781768@nixpkgs.nixlore.dev>
In-Reply-To: <135479.patch.3dd3c78ea9ef@nixpkgs.nixlore.dev>
References: <135479@nixpkgs.nixlore.dev> <135479.patch.3dd3c78ea9ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135479#discussion_r695781768
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/redtimer/default.nix b/pkgs/tools/misc/redtimer/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    ln -s ${livesplit-core}/lib/{liblivesplit_core.so,bindings/LiveSplitCore.rb} .
> +  '';
> +
> +  nativeBuildInputs = [ makeWrapper ruby gems toilet ];
> +  buildInputs = [ ncurses ];
> +
> +  installPhase = ''
> +    mkdir -p $out/{bin,share}

same comment here I guess, though without the dot it's less of a deal
