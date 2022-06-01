From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gittyup: init at 1.1.0
Date: Wed, 01 Jun 2022 00:15:45 +0000
Message-ID: <171694.rc886224649@nixpkgs.nixlore.dev>
In-Reply-To: <171694.patch.9419578cff3a@nixpkgs.nixlore.dev>
References: <171694@nixpkgs.nixlore.dev> <171694.patch.9419578cff3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171694#discussion_r886224649
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gittyup/default.nix b/pkgs/applications/version-management/gittyup/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +    Exec=$out/bin/gittyup
> +    Icon=${pname}
> +    Terminal=false
> +    Type=Application
> +    StartupNotify=true
> +    Categories=GNOME;GTK;Development;Documentation;
> +    MimeType=text/plain;
> +    EOF

Please use makeDesktopItem
