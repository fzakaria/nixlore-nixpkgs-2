From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added krunner-symbols
Date: Tue, 20 Jul 2021 15:34:28 +0000
Message-ID: <130588.rc673235409@nixpkgs.nixlore.dev>
In-Reply-To: <130588.patch.4ac8c881c378@nixpkgs.nixlore.dev>
References: <130588@nixpkgs.nixlore.dev> <130588.patch.4ac8c881c378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130588#discussion_r673235409
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/3rdparty/addons/krunner-symbols.nix b/pkgs/desktops/plasma-5/3rdparty/addons/krunner-symbols.nix
> @@ -0,0 +1,39 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-YsoZdPTWpk3/YERwerrVEcaf2IfGVJwpq32onhP8Exo=";
> +  };
> +
> +  buildInputs = [ qtbase ki18n kdelibs4support krunner ];
> +  nativeBuildInputs = [ cmake wrapQtAppsHook extra-cmake-modules ];
> +
> +  prePatch = ''

```suggestion
  postPatch = ''
```
