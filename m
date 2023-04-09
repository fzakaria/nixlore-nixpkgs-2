From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webfontkitgenerator: init at 1.0.3
Date: Sun, 09 Apr 2023 01:14:48 +0000
Message-ID: <208409.rc1161177029@nixpkgs.nixlore.dev>
In-Reply-To: <208409.patch.8b9b0f56b3e7@nixpkgs.nixlore.dev>
References: <208409@nixpkgs.nixlore.dev> <208409.patch.8b9b0f56b3e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208409#discussion_r1161177029
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/webfontkitgenerator/default.nix b/pkgs/applications/misc/webfontkitgenerator/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    hash = "sha256-tOLtDSK1zAjRoCwrSIvH50U19IO6ZO6F+rUynRuT9MY=";
> +  };
> +
> +  nativeBuildInputs = [
> +    appstream-glib
> +    desktop-file-utils
> +    gettext
> +    gobject-introspection

```suggestion
    gobject-introspection
    gtk4 # for gtk4-update-icon-cache
```
