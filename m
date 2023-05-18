From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipperscreen: repackage
Date: Thu, 18 May 2023 08:46:38 +0000
Message-ID: <232357.rc1197566673@nixpkgs.nixlore.dev>
In-Reply-To: <232357.rc1197536627@nixpkgs.nixlore.dev>
References: <232357@nixpkgs.nixlore.dev> <232357.rc1197536627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232357#discussion_r1197566673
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

Please do! <3
`nixpkgs-review pr 232357` in a local nixpkgs copy will build and drop you into a shell with KlipperScreen

I've checked it with my local printer, and it does appear to be working, alas I didn't check bed mesh visualization yet, which miiiiight somehow be using numpy
