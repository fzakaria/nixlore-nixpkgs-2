From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nautilus-open-any-terminal: init at 0.2.15
Date: Mon, 31 Jan 2022 18:35:22 +0000
Message-ID: <157555.rc795955698@nixpkgs.nixlore.dev>
In-Reply-To: <157555@nixpkgs.nixlore.dev>
References: <157555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157555#discussion_r795955698
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/nautilus-open-any-terminal/default.nix b/pkgs/desktops/gnome/extensions/nautilus-open-any-terminal/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  passthru = {
> +    extensionUuid = "nautilus-open-any-terminal@stunkymonkey.github.com";
> +    extensionPortalSlug = "nautilus-open-any-terminal";
> +  };
> +
> +  meta = with lib; {
> +    description = "extension for nautilus, which adds an context-entry for opening other terminal-emulators then `gnome-terminal`.";
> +    license = licenses.gpl3;

`gpl3` is unclear, use `gpl3Plus` or `gpl3Only`. See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.
