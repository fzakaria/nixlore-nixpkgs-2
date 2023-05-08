From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpuppr: init at 0.9.0
Date: Mon, 08 May 2023 01:43:33 +0000
Message-ID: <229281.rc1186959230@nixpkgs.nixlore.dev>
In-Reply-To: <229281@nixpkgs.nixlore.dev>
References: <229281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229281#discussion_r1186959230
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/vpuppr-bin/default.nix b/pkgs/applications/graphics/vpuppr-bin/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +    libXcursor
> +    libXext
> +    libXfixes
> +    libXi
> +    libXinerama
> +    libXrandr
> +    libXrender
> +    makeWrapper

`makeWrapper` should be added to `nativeBuildInputs`.
