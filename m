From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaysettings: init at 2022-05-25
Date: Sun, 29 May 2022 02:30:24 +0000
Message-ID: <175218.rc884200709@nixpkgs.nixlore.dev>
In-Reply-To: <175218.patch.e52caaa8c07b@nixpkgs.nixlore.dev>
References: <175218@nixpkgs.nixlore.dev> <175218.patch.e52caaa8c07b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175218#discussion_r884200709
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/swaysettings/default.nix b/pkgs/applications/misc/swaysettings/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    ninja
> +    pkg-config
> +    python3
> +    vala
> +    wrapGAppsHook
> +  ];
> +
> +  buildInputs = [

I think gsettings-desktop-schemas is required for `org.gnome.desktop.interface` schemas

https://github.com/ErikReider/SwaySettings/blob/c60a235061faf68ca1cf24d22b2aed73eb31e6c0/src/Pages/Themes/Themes_Page.vala#L5
https://nixos.org/manual/nixpkgs/unstable/#ssec-gnome-packaging
