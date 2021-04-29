From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 9.2 -> 9.3
Date: Thu, 29 Apr 2021 20:10:35 +0000
Message-ID: <116365.rc623365825@nixpkgs.nixlore.dev>
In-Reply-To: <116365.patch.a0f410646c54@nixpkgs.nixlore.dev>
References: <116365@nixpkgs.nixlore.dev> <116365.patch.a0f410646c54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116365#discussion_r623365825
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/threejs-sage.nix b/pkgs/applications/science/math/sage/threejs-sage.nix
> @@ -0,0 +1,18 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "threejs-sage";
> +  version = "r122";
> +
> +  src = fetchFromGitHub {

It would be nice to build this from the upstream sources. This is probably more practical though, given the node packaging difficulties.
