From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] owncloud-client: 4.2.0 -> 5.0.0
Date: Sat, 28 Oct 2023 08:55:59 +0000
Message-ID: <259634.rc1375215202@nixpkgs.nixlore.dev>
In-Reply-To: <259634.patch.ae102bbaac9c@nixpkgs.nixlore.dev>
References: <259634@nixpkgs.nixlore.dev> <259634.patch.ae102bbaac9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259634#discussion_r1375215202
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ow/owncloud-client/package.nix b/pkgs/by-name/ow/owncloud-client/package.nix
> @@ -1,46 +1,58 @@
> [...]
> +    qt6Packages.qtkeychain
> +    libre-graph-api-cpp-qt-client
> +    kdsingleapplication
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    libinotify-kqueue sparkleshare
>    ];
>  
> +  wrapQtAppsHook = true;

This shouldn't be used?
