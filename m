From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordbook: init at unstable-2022-11-02
Date: Mon, 28 Nov 2022 21:48:38 +0000
Message-ID: <194581.rc1034086375@nixpkgs.nixlore.dev>
In-Reply-To: <194581.rc1012407143@nixpkgs.nixlore.dev>
References: <194581@nixpkgs.nixlore.dev> <194581.rc1012407143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194581#discussion_r1034086375
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wordbook/default.nix b/pkgs/applications/misc/wordbook/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    glib
> +    gtk4
> +    librsvg
> +    libadwaita
> +    gobject-introspection

Please add a very short comment why so that it is not accidentally removed
