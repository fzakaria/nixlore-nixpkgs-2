From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metadata-cleaner: 2.2.3 -> 2.2.5
Date: Mon, 31 Oct 2022 15:24:41 +0000
Message-ID: <198758.rc1009550700@nixpkgs.nixlore.dev>
In-Reply-To: <198758.rc1009514716@nixpkgs.nixlore.dev>
References: <198758@nixpkgs.nixlore.dev> <198758.rc1009514716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198758#discussion_r1009550700
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/metadata-cleaner/default.nix b/pkgs/applications/misc/metadata-cleaner/default.nix
> @@ -42,13 +42,17 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>      gtk4
>      libadwaita
>      librsvg
>      poppler_gi
>    ];
>  
> +  propagatedNativeBuildInputs = [
> +    gobject-introspection

I didn't notice that it can propagate self right now.
