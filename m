From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Black Box terminal & Marble library
Date: Mon, 29 Aug 2022 12:08:51 +0000
Message-ID: <188609.rc957240461@nixpkgs.nixlore.dev>
In-Reply-To: <188609.patch.7f357eb01bf1@nixpkgs.nixlore.dev>
References: <188609@nixpkgs.nixlore.dev> <188609.patch.7f357eb01bf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188609#discussion_r957240461
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/blackbox-terminal/default.nix b/pkgs/applications/terminal-emulators/blackbox-terminal/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    librsvg
> +  ];
> +
> +  meta = {
> +    description = "A beautiful and simple GTK 4 terminal";
> +    homepage = "https://gitlab.gnome.org/raggesilver/blackbox";
> +    maintainers = [ lib.maintainers.anselmschueler ];
> +    license = lib.licenses.gpl3;

`gpl3` is unclear, use `gpl3Plus` or `gpl3Only`. See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.
