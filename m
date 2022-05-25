From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metamorphose2: 0.9.0 -> 0.10.0 & revert drop
Date: Wed, 25 May 2022 18:50:15 +0000
Message-ID: <174560.rc882010034@nixpkgs.nixlore.dev>
In-Reply-To: <174560.patch.4a0a6218a525@nixpkgs.nixlore.dev>
References: <174560@nixpkgs.nixlore.dev> <174560.patch.4a0a6218a525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174560#discussion_r882010034
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/metamorphose2/default.nix b/pkgs/applications/misc/metamorphose2/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  pname = "metamorphose2";
> +  version = "0.10.0beta";
> +
> +  # exif-py vendored via submodule
> +  # mutagen vendored via copy
> +  src = fetchgit {

Please use fetchFromGitHub

Can we devendor the vendored things?
