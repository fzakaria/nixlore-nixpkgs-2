From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] owncloud-client: 4.2.0 -> 5.0.0
Date: Mon, 16 Oct 2023 18:02:00 +0000
Message-ID: <259634.rc1361075495@nixpkgs.nixlore.dev>
In-Reply-To: <259634.patch.ae102bbaac9c@nixpkgs.nixlore.dev>
References: <259634@nixpkgs.nixlore.dev> <259634.patch.ae102bbaac9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259634#discussion_r1361075495
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/owncloud-client/default.nix b/pkgs/applications/networking/owncloud-client/default.nix
> @@ -1,34 +1,51 @@
> [...]
> +    qt6.qtbase
> +    qt6.qtsvg # Needed for the systray icon
> +    qt6Packages.qtkeychain
> +    libre-graph-api
> +    kdsingleapplication
> +  ] ++ (lib.optionals stdenv.isDarwin [
> +    libinotify-kqueue sparkleshare
> +  ]);

```suggestion
  ];
```
Those are redundant
