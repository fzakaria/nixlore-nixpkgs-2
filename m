From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipperscreen: repackage
Date: Thu, 18 May 2023 08:40:14 +0000
Message-ID: <232357.rc1197560863@nixpkgs.nixlore.dev>
In-Reply-To: <232357.rc1197536627@nixpkgs.nixlore.dev>
References: <232357@nixpkgs.nixlore.dev> <232357.rc1197536627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232357#discussion_r1197560863
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/klipperscreen/default.nix b/pkgs/applications/misc/klipperscreen/default.nix
> @@ -1,28 +1,54 @@
> [...]
> +    requests
> +    websocket-client
> +    pycairo
> +    pygobject3
> +    mpv
> +    six
> +    dbus-python
> +  ];

Could've sworn I saw a distinctive failure to start without it... might've been a different version. Will have to test.
