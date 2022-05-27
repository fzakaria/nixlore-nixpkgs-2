From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curtail: init at 1.3.0
Date: Fri, 27 May 2022 17:36:12 +0000
Message-ID: <174712.rc883835791@nixpkgs.nixlore.dev>
In-Reply-To: <174712.patch.ec4c76e0a8c6@nixpkgs.nixlore.dev>
References: <174712@nixpkgs.nixlore.dev> <174712.patch.ec4c76e0a8c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174712#discussion_r883835791
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/curtail/default.nix b/pkgs/applications/graphics/curtail/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    appstream-glib
> +    python3.pkgs.pygobject3
> +    gobject-introspection
> +    gettext
> +  ];
> +
> +  # This is needed to let gobject-introspection’s setup hook run
> +  # Disabling this breaks icon themes (at least)

```suggestion
  # Currently still required for the gobject-introspection setup hook
```
