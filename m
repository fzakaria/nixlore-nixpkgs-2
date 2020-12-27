From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neochat / spectral cleanups
Date: Sun, 27 Dec 2020 11:04:53 +0000
Message-ID: <107700.rc549098661@nixpkgs.nixlore.dev>
In-Reply-To: <107700.patch.d2da2cb5725c@nixpkgs.nixlore.dev>
References: <107700@nixpkgs.nixlore.dev> <107700.patch.d2da2cb5725c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107700#discussion_r549098661
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kquickimageedit/default.nix b/pkgs/development/libraries/kquickimageedit/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +    domain = "invent.kde.org";
> +    owner = "libraries";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-4X3GO/NPzA3c9KiGIkznLHUjLfNNNnPXif7IFwY5dOM=";
> +  };
> +
> +  nativeBuildInputs = [ extra-cmake-modules ];

Missing meta.
