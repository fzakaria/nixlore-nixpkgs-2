From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nautilus-open-any-terminal: init at 0.2.15
Date: Mon, 31 Jan 2022 18:39:04 +0000
Message-ID: <157555.rc795958394@nixpkgs.nixlore.dev>
In-Reply-To: <157555@nixpkgs.nixlore.dev>
References: <157555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157555#discussion_r795958394
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/nautilus-open-any-terminal/default.nix b/pkgs/desktops/gnome/extensions/nautilus-open-any-terminal/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  PKG_CONFIG_LIBNAUTILUS_EXTENSION_EXTENSIONDIR = "${placeholder "out"}/lib/nautilus/extensions-3.0";
> +
> +  doCheck = false;
> +
> +  passthru = {
> +    extensionUuid = "nautilus-open-any-terminal@stunkymonkey.github.com";
> +    extensionPortalSlug = "nautilus-open-any-terminal";
> +  };

This only makes sense for GNOME Shell extensions.
