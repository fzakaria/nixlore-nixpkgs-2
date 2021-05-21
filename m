From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome:_Package_all_the_Gnome_extensions_?= =?utf-8?q?=E2=80=A6_again=3F!?=
Date: Fri, 21 May 2021 14:10:45 +0000
Message-ID: <118232.rc636951076@nixpkgs.nixlore.dev>
In-Reply-To: <118232.rc636804354@nixpkgs.nixlore.dev>
References: <118232@nixpkgs.nixlore.dev> <118232.rc636804354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118232#discussion_r636951076
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -0,0 +1,281 @@
> [...]
> +                },
> +                …
> +            }
> +
> +            "uuid" is an extension UUID that looks like this (most of the time): "extension-name@username.domain.tld".
> +                   Don't make any assumptions on it, and treat it like an opaque string!
> +            "link" follows the following schema: "/extension/$number/$string/"
> +                   The number is some monotonically increasing and unique to every extension.

Nope, but the "some" was too much.
