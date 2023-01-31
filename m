From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emblem: init at 1.1.0
Date: Tue, 31 Jan 2023 14:42:27 +0000
Message-ID: <213740.rc1092031727@nixpkgs.nixlore.dev>
In-Reply-To: <213740.rc1091692875@nixpkgs.nixlore.dev>
References: <213740@nixpkgs.nixlore.dev> <213740.rc1091692875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213740#discussion_r1092031727
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/emblem/default.nix b/pkgs/applications/graphics/emblem/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    desktop-file-utils
> +    libadwaita
> +    librsvg
> +    libxml2
> +  ];
> +
> +  meta = with lib; {
> +    description = "Generate project icons and avatars from a symbolic icon.";

I forgot about that. Thanks for looking out.
