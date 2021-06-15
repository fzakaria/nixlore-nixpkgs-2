From: "polygon" <polygon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Flowblade
Date: Tue, 15 Jun 2021 10:38:23 +0000
Message-ID: <126569.rc651666240@nixpkgs.nixlore.dev>
In-Reply-To: <126569.rc651383689@nixpkgs.nixlore.dev>
References: <126569@nixpkgs.nixlore.dev> <126569.rc651383689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126569#discussion_r651666240
X-GitHub-Login: polygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/flowblade/default.nix b/pkgs/applications/video/flowblade/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jliljebl";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-/EkI3qiceB5eKTVQnpG+z4e6yaE9hDtn6I+iN/J+h/g=";
> +  };
> +
> +  buildInputs = [ ffmpeg frei0r sox gtk3 python_env gobject-introspection ladspaPlugins ];

Got an `error: value is a set while a list was expected` here. Added it inside the list directly. Hope that works, too,
