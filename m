From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tuxedo-rs: init at 0.2.2
Date: Fri, 22 Sep 2023 00:45:13 +0000
Message-ID: <231384.rc1333743002@nixpkgs.nixlore.dev>
In-Reply-To: <231384@nixpkgs.nixlore.dev>
References: <231384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231384#discussion_r1333743002
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tailor_gui/default.nix b/pkgs/os-specific/linux/tailor_gui/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    meson
> +    ninja
> +    libadwaita
> +    gtk4
> +  ];
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/tailor_gui --set XDG_DATA_DIRS "$out/share/gsettings-schemas/tailor_gui"

maybe we should let `wrapGAppsHook4` handle this instead
