From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Wed, 17 Mar 2021 21:44:17 +0000
Message-ID: <108414.rc596403742@nixpkgs.nixlore.dev>
In-Reply-To: <108414.patch.ed6ea6649541@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.patch.ed6ea6649541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r596403742
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/update-extensions.py b/pkgs/desktops/gnome-3/extensions/update-extensions.py
> @@ -0,0 +1,245 @@
> [...]
> +                }
> +            }
> +
> +            "uuid" is an extension UUID that roughly looks like this: "extension-name@username.domain.tld".
> +            "link" follows the following schema: "/extension/$number/$extension-name/".
> +            The keys of "shell_version_map" are Gnome shell version numbers.
> +
> +        Output: a json object to be stored, or None of the extension should be skipped. Schema:

s/of/if/
