From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgtk-menu: init at 1.4.1
Date: Sun, 19 Jul 2020 12:49:42 +0000
Message-ID: <93456.rc456904991@nixpkgs.nixlore.dev>
In-Reply-To: <93456.patch.ecd847ece848@nixpkgs.nixlore.dev>
References: <93456@nixpkgs.nixlore.dev> <93456.patch.ecd847ece848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93456#discussion_r456904991
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sgtk-menu/default.nix b/pkgs/applications/misc/sgtk-menu/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  propagatedBuildInputs = [ setuptools pygobject3 pycairo ];
> +
> +  # Required for librsvg & gdk-pixbuf to work
> +  strictDeps = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "A themeable, searchable, gtk3-based system launcher.";

```suggestion
    description = "A themeable, searchable, gtk3-based system launcher";
```
As per https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md
