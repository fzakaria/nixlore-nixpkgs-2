From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python39Packages.opensfm: init at 0.5.2
Date: Sun, 23 Jan 2022 23:45:18 +0000
Message-ID: <152957.rc790348594@nixpkgs.nixlore.dev>
In-Reply-To: <152957.patch.b79969213215@nixpkgs.nixlore.dev>
References: <152957@nixpkgs.nixlore.dev> <152957.patch.b79969213215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152957#discussion_r790348594
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +  version = "0.5.2";
> +  src = fetchFromGitHub {
> +    owner = "mapillary";
> +    repo = "OpenSfM";
> +    # Fixing by commit-id until the upstream issues are solved
> +    rev = "2a1c9be07f47f6e26f87fedf8275fcf8ff7b8487";
> +    sha256 = "sha256-CARPFuYypgV1YcqZp//Qws8YrV25Z+w/dWB7MbFAKys=";
> +    fetchSubmodules = true;

Why do we use their pybind11? Can't we use the nixpkgs one?
