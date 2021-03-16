From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimix-cursors init at 1.0
Date: Tue, 16 Mar 2021 23:18:06 +0000
Message-ID: <107609.rc595604717@nixpkgs.nixlore.dev>
In-Reply-To: <107609.patch.94a94459c4db@nixpkgs.nixlore.dev>
References: <107609@nixpkgs.nixlore.dev> <107609.patch.94a94459c4db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107609#discussion_r595604717
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/vimix-cursors/default.nix b/pkgs/data/icons/vimix-cursors/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    rev = version;
> +    sha256 = "0bij0x916lbxph28i3d4hz5l6mzk5fa68mf21jnl7y9rpxx07xsd";
> +  };
> +
> +  nativeBuildInputs = [ python3Packages.cairosvg xcursorgen ];
> +
> +  patches = [
> +    (fetchpatch {

What is the function of these patches? It might be a good idea to add a comment above each one (https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md)
