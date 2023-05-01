From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trayscale: init at 0.9.6
Date: Mon, 01 May 2023 17:25:21 +0000
Message-ID: <229323.rc1181738375@nixpkgs.nixlore.dev>
In-Reply-To: <229323.patch.a02f9c10ea0b@nixpkgs.nixlore.dev>
References: <229323@nixpkgs.nixlore.dev> <229323.patch.a02f9c10ea0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229323#discussion_r1181738375
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/trayscale/default.nix b/pkgs/applications/networking/trayscale/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X=deedles.dev/trayscale/internal/version.version=${version}"
> +  ];
> +
> +  nativeBuildInputs = [ pkg-config wrapGAppsHook4 ];
> +  buildInputs = [ gtk4 gobject-introspection libadwaita ];

gobject-introspection goes to nativeBuildInputs
