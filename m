From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.packages.grumphp: init at 1.8.1
Date: Sun, 13 Feb 2022 09:00:22 +0000
Message-ID: <159666.rc805302915@nixpkgs.nixlore.dev>
In-Reply-To: <159666.rc805236946@nixpkgs.nixlore.dev>
References: <159666@nixpkgs.nixlore.dev> <159666.rc805236946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159666#discussion_r805302915
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/grumphp/default.nix b/pkgs/development/php-packages/grumphp/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  dontUnpack = true;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin

Right I did it ! I took inspiration from already existing packages. Should we also reproduce this on all other packages overriding `installPhase` too ?
