From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fragments: init at 1.5
Date: Sun, 15 Aug 2021 00:18:39 +0000
Message-ID: <134007.rc689007892@nixpkgs.nixlore.dev>
In-Reply-To: <134007@nixpkgs.nixlore.dev>
References: <134007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134007#discussion_r689007892
X-GitHub-Login: SuperSandro2000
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

Are you sure we need all 4 build tools?
