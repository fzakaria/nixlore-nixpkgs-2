From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome:_Package_all_the_Gnome_extensions_?= =?utf-8?q?=E2=80=A6_again=3F!?=
Date: Fri, 21 May 2021 14:25:06 +0000
Message-ID: <118232.rc636962069@nixpkgs.nixlore.dev>
In-Reply-To: <118232.rc636806527@nixpkgs.nixlore.dev>
References: <118232@nixpkgs.nixlore.dev> <118232.rc636806527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118232#discussion_r636962069
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -0,0 +1,281 @@
> [...]
> +                "description": str,
> +                "link": str,
> +                "shell_version_map": {
> +                    str: { "version": int, "sha256": str },
> +                    …
> +                },
> +                "metadata": <hex>
> +            }

I'd prefer thinking of input and output as separate. They may share a lot of the keys with the same data types, but many of the values will be modified or processed; only a few simply get passed along (in fact, only `uuid`).
