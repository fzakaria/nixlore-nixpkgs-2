From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python39Packages.opensfm: init at 0.5.2
Date: Fri, 31 Dec 2021 20:59:03 +0000
Message-ID: <152957.rc777055130@nixpkgs.nixlore.dev>
In-Reply-To: <152957.patch.b79969213215@nixpkgs.nixlore.dev>
References: <152957@nixpkgs.nixlore.dev> <152957.patch.b79969213215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152957#discussion_r777055130
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +      checkInputs = [ pytestCheckHook ];
> +      dontUseCmakeBuildDir = true;
> +      dontUseCmakeConfigure = true;
> +      cmakeFlags = [
> +        "-Bcmake_build"
> +        "-Sopensfm/src"
> +      ];
> +      patches = [ ./fix-cmake.patch ];

Can we fetch this from upstream? It's there a chance we could upstream this?
