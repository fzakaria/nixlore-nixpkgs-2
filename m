From: "hjones2199" <hjones2199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] siril: init at 0.99.6
Date: Wed, 11 Nov 2020 17:14:19 +0000
Message-ID: <103338.rc521511246@nixpkgs.nixlore.dev>
In-Reply-To: <103338.rc521201471@nixpkgs.nixlore.dev>
References: <103338@nixpkgs.nixlore.dev> <103338.rc521201471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103338#discussion_r521511246
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/siril/default.nix b/pkgs/applications/science/astronomy/siril/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +}:
> +
> +
> +stdenv.mkDerivation rec {
> +  pname = "siril";
> +  version = "0.99.6";
> +
> +  src = fetchgit {

Is there a way to retrieve submodules with fetchFromGitLab? I originally had it that way but it fails to pull some out of tree libraries (that are specific to this piece of software so I feel it would be a mistake to package them independently).
