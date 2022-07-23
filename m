From: "CaptainJawZ" <CaptainJawZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] furtherhance: init at 1.6.0
Date: Sat, 23 Jul 2022 02:30:00 +0000
Message-ID: <182405.rc928067247@nixpkgs.nixlore.dev>
In-Reply-To: <182405.rc928023378@nixpkgs.nixlore.dev>
References: <182405@nixpkgs.nixlore.dev> <182405.rc928023378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182405#discussion_r928067247
X-GitHub-Login: CaptainJawZ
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

Yeah that line isnt necessary! I should've removed it from the start, sorry about that! pushed the commit, I am incredibly thankful for your patience helping me with all of this! pushed the commit with all your requested changes.
