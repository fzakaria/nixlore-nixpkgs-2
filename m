From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus-theme-tools: init at 4.2.0
Date: Thu, 18 Nov 2021 15:27:23 +0000
Message-ID: <146361.rc752354356@nixpkgs.nixlore.dev>
In-Reply-To: <146361.patch.f77e5fd2d386@nixpkgs.nixlore.dev>
References: <146361@nixpkgs.nixlore.dev> <146361.patch.f77e5fd2d386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146361#discussion_r752354356
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ibus-theme-tools/default.nix b/pkgs/tools/misc/ibus-theme-tools/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "openSUSE";
> +    repo = "IBus-Theme-Tools";
> +    rev = "v${version}";
> +    sha256 = "0i8vwnikwd1bfpv4xlgzc51gn6s18q58nqhvcdiyjzcmy3z344c2";
> +  };
> +
> +  propagatedBuildInputs = [ python3Packages.tinycss2 python3Packages.pygobject3 gettext ];

Why propagate gettext?
