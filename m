From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] furtherhance: init at 1.6.0
Date: Fri, 22 Jul 2022 23:33:33 +0000
Message-ID: <182405.rc928043887@nixpkgs.nixlore.dev>
In-Reply-To: <182405.rc928023378@nixpkgs.nixlore.dev>
References: <182405@nixpkgs.nixlore.dev> <182405.rc928023378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182405#discussion_r928043887
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/furtherance/default.nix b/pkgs/applications/misc/furtherance/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    rustPlatform.rust.cargo
> +    rustPlatform.rust.rustc
> +    wrapGAppsHook4
> +  ];
> +
> +  buildInputs = [ dbus glib gtk4 libadwaita sqlite ];
> +
> +  # doCheck = true;

Yes, `doCheck`. Looking at the application, it doesn't seem to have any tests, so you can remove it just fine (unless I'm wrong, please let me know if that's the case).
