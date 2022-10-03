From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eartag: init at 0.2.1
Date: Mon, 03 Oct 2022 20:23:10 +0000
Message-ID: <190693.rc986188379@nixpkgs.nixlore.dev>
In-Reply-To: <190693.patch.ce8874a16cb9@nixpkgs.nixlore.dev>
References: <190693@nixpkgs.nixlore.dev> <190693.patch.ce8874a16cb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190693#discussion_r986188379
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/eartag/default.nix b/pkgs/applications/audio/eartag/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    ninja
> +    glib
> +    desktop-file-utils
> +    appstream-glib
> +    pkg-config
> +    gettext
> +    wrapGAppsHook4
> +  ];

```suggestion
  ] ++ lib.optional stdenv.isDarwin gtk4; # for gtk4-update-icon-cache
```
