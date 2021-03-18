From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Thu, 18 Mar 2021 11:57:52 +0000
Message-ID: <108414.rc596801673@nixpkgs.nixlore.dev>
In-Reply-To: <108414.rc596406713@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.rc596406713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r596801673
X-GitHub-Login: maralorn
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

I am still irked by $number and $extension-name, because I don‘t know what they are. It feels like they should be variables from the context but they aren‘t.
