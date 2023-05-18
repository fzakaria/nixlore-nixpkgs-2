From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipperscreen: repackage
Date: Thu, 18 May 2023 11:12:01 +0000
Message-ID: <232357.rc1197694851@nixpkgs.nixlore.dev>
In-Reply-To: <232357.rc1197536627@nixpkgs.nixlore.dev>
References: <232357@nixpkgs.nixlore.dev> <232357.rc1197536627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232357#discussion_r1197694851
X-GitHub-Login: lovesegfault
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

If I had to guess where numpy is used, it'd be in bed mesh stuff. With that said, I found the commit which removed numpy and matplotlib: https://github.com/jordanruthe/KlipperScreen/commit/ce6158ad91ca1f556a20c3b429cc7ed241c69931

Seems they just re-implemented it without those deps at some point.
