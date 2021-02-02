From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Tue, 02 Feb 2021 10:09:28 +0000
Message-ID: <108414.rc568477686@nixpkgs.nixlore.dev>
In-Reply-To: <108414.rc568035490@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.rc568035490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r568477686
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/update-extensions.py b/pkgs/desktops/gnome-3/extensions/update-extensions.py
> @@ -0,0 +1,136 @@
> [...]
> +
> +import urllib.request, urllib.error, json, types
> +from typing import List, Set, Dict, Optional
> +
> +# We don't want all those deprecated legacy extensions
> +# Group extensions by Gnome version for compatibility reasons
> +supported_versions = {
> +    "36": {

I will try to modify it so that one only has to specify major versions.
