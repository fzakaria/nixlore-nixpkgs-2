From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Thu, 11 Mar 2021 00:53:13 +0000
Message-ID: <108414.rc591987608@nixpkgs.nixlore.dev>
In-Reply-To: <108414.rc591944567@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.rc591944567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r591987608
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/update-extensions.py b/pkgs/desktops/gnome-3/extensions/update-extensions.py
> @@ -0,0 +1,188 @@
> [...]
> +        extension_versions[shell_version] = {
> +            "version": str(extension_version),
> +            "sha256": sha256,
> +        }
> +    return extension_versions
> +
> +def pname_from_url(url: str) -> Tuple[str, str]:
> +    ''' Parse something like "/extension/1475/battery-time/" and output ("battery-time", "1475") '''

https://github.com/psf/black
