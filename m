From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webfontkitgenerator: init at 1.0.3
Date: Fri, 12 May 2023 16:05:20 +0000
Message-ID: <208409.rc1192554614@nixpkgs.nixlore.dev>
In-Reply-To: <208409.patch.8b9b0f56b3e7@nixpkgs.nixlore.dev>
References: <208409@nixpkgs.nixlore.dev> <208409.patch.8b9b0f56b3e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208409#discussion_r1192554614
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/webfontkitgenerator/default.nix b/pkgs/applications/misc/webfontkitgenerator/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    appstream-glib
> +    desktop-file-utils
> +    gettext
> +    gobject-introspection
> +    gtk3 # For gtk-update-icon-cache
> +    gtk4

```suggestion
    gtk4 # For gtk4-update-icon-cache
```
