From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doublecmd: init at 1.0.2
Date: Sat, 22 Jan 2022 22:58:44 +0000
Message-ID: <153228.rc790193345@nixpkgs.nixlore.dev>
In-Reply-To: <153228.rc786599921@nixpkgs.nixlore.dev>
References: <153228@nixpkgs.nixlore.dev> <153228.rc786599921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153228#discussion_r790193345
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/double-commander/default.nix b/pkgs/applications/misc/double-commander/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    qt5.qtbase
> +    libqt5pas
> +    gtk2
> +    dbus.lib
> +  ];

Thanks, applied in fe0fe8d6b0ebe88ed7bff6309c3b786592a9d2bd
