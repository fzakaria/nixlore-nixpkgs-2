From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] czkawka: init at 3.0.0
Date: Mon, 15 Mar 2021 17:36:43 +0000
Message-ID: <116441.rc594546235@nixpkgs.nixlore.dev>
In-Reply-To: <116441.patch.8483e9b3870a@nixpkgs.nixlore.dev>
References: <116441@nixpkgs.nixlore.dev> <116441.patch.8483e9b3870a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116441#discussion_r594546235
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/czkawka/default.nix b/pkgs/tools/misc/czkawka/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    pango
> +    gdk-pixbuf
> +    atk
> +    gtk3
> +  ];
> +
> +  meta = with lib; {
> +    description = "Czkawka is a simple, fast and easy to use app to remove unnecessary files from your computer.";

```suggestion
    description = "A simple, fast and easy to use app to remove unnecessary files from your computer";
```
