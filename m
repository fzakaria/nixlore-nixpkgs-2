From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] febio-studio: init at 1.6.1
Date: Wed, 16 Feb 2022 14:44:32 +0000
Message-ID: <159212.rc808062306@nixpkgs.nixlore.dev>
In-Reply-To: <159212.rc806172263@nixpkgs.nixlore.dev>
References: <159212@nixpkgs.nixlore.dev> <159212.rc806172263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159212#discussion_r808062306
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/febio-studio/default.nix b/pkgs/applications/science/biology/febio-studio/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/
> +    cp -R bin $out/
> +  '';
> +
> +  nativeBuildInputs = [ cmake gcc wrapQtAppsHook ];

not really sure, I took this from https://nixos.wiki/wiki/Qt#Packaging
