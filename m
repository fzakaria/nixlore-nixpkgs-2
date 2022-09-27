From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libadw, gtk4, gtkmm4: update; libpanel init at 1.0.1
Date: Tue, 27 Sep 2022 20:04:05 +0000
Message-ID: <193125.rc981662117@nixpkgs.nixlore.dev>
In-Reply-To: <193125.patch.67b50b7dd3fd@nixpkgs.nixlore.dev>
References: <193125@nixpkgs.nixlore.dev> <193125.patch.67b50b7dd3fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193125#discussion_r981662117
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpanel/default.nix b/pkgs/development/libraries/libpanel/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    gi-docgen
> +  ];
> +
> +  buildInputs = [
> +    glib
> +    libadwaita
> +    gtk4
> +  ];

can you please sort these list entries alphabetically?
