From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] protonvpn-gui, protonvpn-cli: init at 1.0.1, 3.7.2
Date: Mon, 05 Jul 2021 17:05:18 +0000
Message-ID: <129333.rc664055790@nixpkgs.nixlore.dev>
In-Reply-To: <129333.patch.7a55069def00@nixpkgs.nixlore.dev>
References: <129333@nixpkgs.nixlore.dev> <129333.patch.7a55069def00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129333#discussion_r664055790
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protonvpn-nm-lib/default.nix b/pkgs/development/python-modules/protonvpn-nm-lib/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    systemd
> +  ];
> +
> +  meta = with lib; {
> +    description = "ProtonVPN NM Library";
> +    homepage = "https://github.com/ProtonVPN/protonvpn-nm-lib";
> +    license = licenses.gpl3;
> +    maintainers = [ ];

This must be set.
