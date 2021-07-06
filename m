From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] protonvpn-gui, protonvpn-cli: init at 1.0.1, 3.7.2
Date: Tue, 06 Jul 2021 00:11:16 +0000
Message-ID: <129333.rc664162232@nixpkgs.nixlore.dev>
In-Reply-To: <129333.rc664055737@nixpkgs.nixlore.dev>
References: <129333@nixpkgs.nixlore.dev> <129333.rc664055737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129333#discussion_r664162232
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26357,10 +26357,14 @@ in
>  
>    protonmail-bridge = callPackage ../applications/networking/protonmail-bridge { };
>  
> -  protonvpn-cli = callPackage ../applications/networking/protonvpn-cli { };
> +  protonvpn-community-cli = callPackage ../applications/networking/protonvpn-community-cli { };
> +
> +  protonvpn-legacy-gui = callPackage ../applications/networking/protonvpn-legacy-gui { };

I thought the new packages replace the old one. Is there a good reason to continue to use the old package if it is no longer being developed?
