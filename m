From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] curtail: init at 1.3.0
Date: Tue, 24 May 2022 22:40:35 +0000
Message-ID: <173520.rc881030221@nixpkgs.nixlore.dev>
In-Reply-To: <173520@nixpkgs.nixlore.dev>
References: <173520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173520#discussion_r881030221
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/curtail/default.nix b/pkgs/applications/graphics/curtail/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  ];
> +
> +  # This is needed to let gobject-introspection’s setup hook run
> +  # Disabling this breaks icon themes (at least)
> +  strictDeps = false;
> +
> +  # Tells the Python builder to use normal building methods instead of using a setup.py
> +  format = "other";

```suggestion
```
