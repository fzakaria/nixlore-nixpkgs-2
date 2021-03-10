From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Wed, 10 Mar 2021 23:22:43 +0000
Message-ID: <108414.rc591945498@nixpkgs.nixlore.dev>
In-Reply-To: <108414.patch.ed6ea6649541@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.patch.ed6ea6649541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r591945498
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/update-extensions.py b/pkgs/desktops/gnome-3/extensions/update-extensions.py
> @@ -0,0 +1,188 @@
> [...]
> +    # The encode-decode trick also produces "\\n", but Nix supports "\n".
> +    return string.encode('unicode-escape').decode().replace("\\n", "\n")
> +
> +package_name_registry: Set[str] = set()
> +
> +def process_extension(extension: Dict[str, Any]) -> Optional[Dict[str, Any]]:
> +    '''
> +    Process an extension.

What is processing? Perhapts you mean to explain this in a sentence. Doesn't have to be verbose but explain the purpose not just the name.
