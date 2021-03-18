From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Thu, 18 Mar 2021 18:20:42 +0000
Message-ID: <108414.rc597132893@nixpkgs.nixlore.dev>
In-Reply-To: <108414.rc596830742@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.rc596830742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r597132893
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/update-extensions.py b/pkgs/desktops/gnome-3/extensions/update-extensions.py
> @@ -0,0 +1,247 @@
> [...]
> +
> +                for extension in data:
> +                    extensions += [extension]
> +
> +                # If our page isn't "full", it must have been the last one
> +                if responseLength < 25:
> +                    logging.debug(
> +                        f"\tThis page only has {responseLength} entries, so it must be the last one."

Thanks for the notice, but I think changing this would not improve the readability of the code, and the performance impact of this is absolutely negligible.
