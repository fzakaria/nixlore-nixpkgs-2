From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python39Packages.opensfm: init at 0.5.2
Date: Sun, 02 Jan 2022 19:37:33 +0000
Message-ID: <152957.rc777246512@nixpkgs.nixlore.dev>
In-Reply-To: <152957.rc777055130@nixpkgs.nixlore.dev>
References: <152957@nixpkgs.nixlore.dev> <152957.rc777055130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152957#discussion_r777246512
X-GitHub-Login: SomeoneSerge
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

@SuperSandro2000 may I mark these two comments as resolved?
