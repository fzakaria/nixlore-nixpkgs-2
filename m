From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oregano: init at 0.84.43
Date: Thu, 22 Jun 2023 09:33:38 +0000
Message-ID: <237470.rc1238266465@nixpkgs.nixlore.dev>
In-Reply-To: <237470@nixpkgs.nixlore.dev>
References: <237470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237470#discussion_r1238266465
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/oregano/default.nix b/pkgs/applications/science/electronics/oregano/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    gtk3
> +    gtksourceview
> +    intltool
> +    libxml2
> +    perl
> +    pkg-config
> +    python3
> +  ];

`groff`, `perl`, `intltool`, `pkg-config` and `python3` should go into `nativeBuildInputs` as they run on the build platform when building (i.e. they need to be "native" packages when cross-compiling).
