From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bottles: 2022.5.28-trento-3 -> 2022.7.28-brescia-2
Date: Sun, 17 Jul 2022 09:36:21 +0000
Message-ID: <181819.rc922803964@nixpkgs.nixlore.dev>
In-Reply-To: <181819.patch.b307f3c3772c@nixpkgs.nixlore.dev>
References: <181819@nixpkgs.nixlore.dev> <181819.patch.b307f3c3772c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181819#discussion_r922803964
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
> @@ -55,8 +55,9 @@ python3Packages.buildPythonApplication rec {
> [...]
>      gsettings-desktop-schemas
>      gspell
> -    gtk3
> -    gtksourceview4
> +    gtk4
> +    gtksourceview5
> +    libadwaita
>      libhandy

Haven't read any upstream changes but I actually don't think gtk4 apps should depend on libhandy :thinking:
