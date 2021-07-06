From: "NKJe" <NKJe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] protonvpn-gui, protonvpn-cli: init at 1.0.1, 3.7.2
Date: Tue, 06 Jul 2021 15:13:13 +0000
Message-ID: <129333.rc664648073@nixpkgs.nixlore.dev>
In-Reply-To: <129333.rc664055737@nixpkgs.nixlore.dev>
References: <129333@nixpkgs.nixlore.dev> <129333.rc664055737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129333#discussion_r664648073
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

No they would be unable to. We could use the old names and add `official` at the end of the new packages, as such:
- `protonvpn-cli-official`
- `protonvpn-gui-official`
