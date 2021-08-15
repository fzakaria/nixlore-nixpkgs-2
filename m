From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fragments: init at 1.5
Date: Sun, 15 Aug 2021 08:19:02 +0000
Message-ID: <134007.rc689051165@nixpkgs.nixlore.dev>
In-Reply-To: <134007.rc689007892@nixpkgs.nixlore.dev>
References: <134007@nixpkgs.nixlore.dev> <134007.rc689007892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134007#discussion_r689051165
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/apps/fragments/default.nix b/pkgs/desktops/gnome/apps/fragments/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    meson
> +    vala
> +    ninja
> +    pkg-config
> +    cmake

The cmake requirement turned out to just be a warning, but all the other ones are hard dependencies
