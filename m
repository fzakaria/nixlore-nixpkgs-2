From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipperscreen: repackage
Date: Thu, 18 May 2023 08:30:33 +0000
Message-ID: <232357.rc1197551663@nixpkgs.nixlore.dev>
In-Reply-To: <232357.rc1197536627@nixpkgs.nixlore.dev>
References: <232357@nixpkgs.nixlore.dev> <232357.rc1197536627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232357#discussion_r1197551663
X-GitHub-Login: cab404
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

That's a list copied over from it's [requirements](https://github.com/jordanruthe/KlipperScreen/blob/master/scripts/KlipperScreen-requirements.txt)

numpy is not used in any way in the source, and not ever referenced — can you please elaborate it's inclusion?
pycairo is there
as for librsvg — it is propagated via wrapGApps
