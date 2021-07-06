From: "NKJe" <NKJe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] protonvpn-gui, protonvpn-cli: init at 1.0.1, 3.7.2
Date: Tue, 06 Jul 2021 02:21:09 +0000
Message-ID: <129333.rc664193090@nixpkgs.nixlore.dev>
In-Reply-To: <129333.rc664055737@nixpkgs.nixlore.dev>
References: <129333@nixpkgs.nixlore.dev> <129333.rc664055737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129333#discussion_r664193090
X-GitHub-Login: NKJe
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

I believe that they renamed it the repository to indicate that the old package would not be officially supported (I'm not sure to what extent is was officially supported previously). They've also recently included a notice in the old package, informing users on systems with networkmanager, about the new package. The only reason I'm slightly skeptical about removing the old packages is that I don't know the extent of the usage of these packages in the community. We could possibly give the maintainers of the old packages some time to share their insights.
