From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpDocumentor: init at 3.3.1
Date: Tue, 21 Mar 2023 14:19:59 +0000
Message-ID: <221985.rc1143462522@nixpkgs.nixlore.dev>
In-Reply-To: <221985.rc1141316902@nixpkgs.nixlore.dev>
References: <221985@nixpkgs.nixlore.dev> <221985.rc1141316902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221985#discussion_r1143462522
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/phpDocumentor/default.nix b/pkgs/tools/misc/phpDocumentor/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  dontUnpack = true;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin

Fixed.
