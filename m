From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtfm: init at 0.2.2
Date: Tue, 25 Jul 2023 17:27:29 +0000
Message-ID: <244326.rc1273872414@nixpkgs.nixlore.dev>
In-Reply-To: <244326.patch.b90555efe6e5@nixpkgs.nixlore.dev>
References: <244326@nixpkgs.nixlore.dev> <244326.patch.b90555efe6e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244326#discussion_r1273872414
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rtfm/default.nix b/pkgs/applications/misc/rtfm/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    gi-crystal
> +    ] ++ lib.optionals stdenv.isDarwin [ desktopToDarwinBundle ];
> +
> +  buildInputs = [
> +    webkitgtk_6_0
> +    sqlite
> +    libadwaita
> +    (gtk4.override { x11Support = true; })

```suggestion
    gtk4'
```
