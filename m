From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Mopidy-Bandcamp
Date: Mon, 18 Jul 2022 21:42:24 +0000
Message-ID: <182010.rc923885892@nixpkgs.nixlore.dev>
In-Reply-To: <182010.patch.61b0cd2d13e5@nixpkgs.nixlore.dev>
References: <182010@nixpkgs.nixlore.dev> <182010.patch.61b0cd2d13e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182010#discussion_r923885892
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/bandcamp.nix b/pkgs/applications/audio/mopidy/bandcamp.nix
> @@ -0,0 +1,21 @@
> [...]
> +  src = python3Packages.fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-wg9zcOKfZQRhpyA1Cu5wvdwKpmrlcr2m9mrqBHgUXAQ=";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [ mopidy pykka ];
> +
> +  doCheck = false;

If there are not tests a pthonImportsCheck should be added.
