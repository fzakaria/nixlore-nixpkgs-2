From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Wed, 17 Mar 2021 22:25:24 +0000
Message-ID: <108414.rc596424204@nixpkgs.nixlore.dev>
In-Reply-To: <108414.rc596406713@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.rc596406713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r596424204
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/update-extensions.py b/pkgs/desktops/gnome-3/extensions/update-extensions.py
> @@ -0,0 +1,245 @@
> [...]
> +                "shell_version_map": {
> +                    str: { "pk": int, "version": int },
> +                    …
> +                }
> +            }
> +
> +            "uuid" is an extension UUID that roughly looks like this: "extension-name@username.domain.tld".
> +            "link" follows the following schema: "/extension/$number/$extension-name/".

I instead went the opposite way and removed all unused keys, including `pk`. For the current packaging approach, it doesn't really matter anymore.
