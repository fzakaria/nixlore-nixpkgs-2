From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Thu, 11 Mar 2021 00:28:26 +0000
Message-ID: <108414.rc591978427@nixpkgs.nixlore.dev>
In-Reply-To: <108414.rc591954903@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.rc591954903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r591978427
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/update-extensions.py b/pkgs/desktops/gnome-3/extensions/update-extensions.py
> @@ -0,0 +1,188 @@
> +#!/usr/bin/env python3

Is 

```sh
#!/usr/bin/env nix-shell
#!nix-shell -i python3 -p python3
```

enough? If not, please point me to some examples of what you mean.
