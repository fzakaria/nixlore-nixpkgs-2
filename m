From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nautilus-open-any-terminal: init at 0.2.15
Date: Wed, 02 Feb 2022 11:30:28 +0000
Message-ID: <157555.rc797513042@nixpkgs.nixlore.dev>
In-Reply-To: <157555.patch.4b259a5334b4@nixpkgs.nixlore.dev>
References: <157555@nixpkgs.nixlore.dev> <157555.patch.4b259a5334b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157555#discussion_r797513042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nautilus-open-any-terminal/default.nix b/pkgs/tools/misc/nautilus-open-any-terminal/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  postInstall = ''
> +    glib-compile-schemas "$out/share/glib-2.0/schemas"
> +  '';
> +
> +  PKG_CONFIG_LIBNAUTILUS_EXTENSION_EXTENSIONDIR = "${placeholder "out"}/lib/nautilus/extensions-3.0";
> +
> +  meta = with lib; {
> +    description = "extension for nautilus, which adds an context-entry for opening other terminal-emulators then `gnome-terminal`.";

```suggestion
    description = "Extension for nautilus, which adds an context-entry for opening other terminal-emulators then `gnome-terminal`";
```
