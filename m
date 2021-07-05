From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] protonvpn-gui, protonvpn-cli: init at 1.0.1, 3.7.2
Date: Mon, 05 Jul 2021 17:07:09 +0000
Message-ID: <129333.rc664056352@nixpkgs.nixlore.dev>
In-Reply-To: <129333.patch.18b3042af149@nixpkgs.nixlore.dev>
References: <129333@nixpkgs.nixlore.dev> <129333.patch.18b3042af149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129333#discussion_r664056352
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonvpn-gui/default.nix b/pkgs/applications/networking/protonvpn-gui/default.nix
> @@ -1,89 +1,61 @@
> [...]
> -    description = "Linux GUI for ProtonVPN, written in Python";
> -    homepage = "https://github.com/ProtonVPN/linux-gui";
> -    maintainers = with maintainers; [ offline ];
> +    description = "ProtonVPN Linux App";
> +    homepage = "https://github.com/ProtonVPN/linux-app";
>      license = licenses.gpl3;
> -    platforms = platforms.linux;
> +    maintainers = [ ];

This needs to be set.
