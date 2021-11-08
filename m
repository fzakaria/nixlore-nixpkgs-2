From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openmw: 0.46 -> 0.47
Date: Mon, 08 Nov 2021 22:34:59 +0000
Message-ID: <144798.rc745145774@nixpkgs.nixlore.dev>
In-Reply-To: <144798.rc744992716@nixpkgs.nixlore.dev>
References: <144798@nixpkgs.nixlore.dev> <144798.rc744992716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144798#discussion_r745145774
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/collada-dom/default.nix b/pkgs/development/libraries/collada-dom/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "collada-dom";
> +  version = "rdiankov-2020-01-03";
> +
> +  src = fetchFromGitHub {
> +    owner = "rdiankov";
> +    repo = "collada-dom";
> +    rev = "c1e20b7d6ff806237030fe82f126cb86d661f063";

It is just that I checked this commit matches a commit from the repository.
