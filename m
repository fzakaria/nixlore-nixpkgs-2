From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] protonvpn-gui, protonvpn-cli: init at 1.0.1, 3.7.2
Date: Thu, 12 Aug 2021 16:14:16 +0000
Message-ID: <129333.rc687888158@nixpkgs.nixlore.dev>
In-Reply-To: <129333.patch.7a55069def00@nixpkgs.nixlore.dev>
References: <129333@nixpkgs.nixlore.dev> <129333.patch.7a55069def00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129333#discussion_r687888158
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protonvpn-nm-lib/default.nix b/pkgs/development/python-modules/protonvpn-nm-lib/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    })
> +  ];
> +
> +  # Fails because it attempts to connect to DBUS
> +  doCheck = false;
> +
> +  # Disabled because importing creates a log folder
> +  # pythonImportsCheck = [ "protonvpn_nm_lib.api" ];

In $HOME? or where? Could we do something like ``export HOME=TMPDIR``?
