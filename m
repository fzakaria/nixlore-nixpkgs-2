From: "JonBoyleCoding" <JonBoyleCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpuppr: init at 0.9.0
Date: Tue, 02 May 2023 09:56:03 +0000
Message-ID: <229281.rc1182341508@nixpkgs.nixlore.dev>
In-Reply-To: <229281.rc1182035213@nixpkgs.nixlore.dev>
References: <229281@nixpkgs.nixlore.dev> <229281.rc1182035213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229281#discussion_r1182341508
X-GitHub-Login: JonBoyleCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/vpuppr/default.nix b/pkgs/applications/graphics/vpuppr/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +  buildPhase = ''
> +    chmod +x vpuppr.x86_64
> +  '';
> +
> +  installPhase = ''
> +    # Create the directory structure
> +    mkdir -p $out/share/vpuppr
> +    cp -r * $out/share/vpuppr/

The pre-compiled `vpuppr` requires it to be in in a relative location to its resources folder as far as I could work out.
