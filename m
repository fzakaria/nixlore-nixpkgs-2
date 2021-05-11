From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 9.2 -> 9.3
Date: Tue, 11 May 2021 20:44:42 +0000
Message-ID: <116365.rc630528265@nixpkgs.nixlore.dev>
In-Reply-To: <116365.rc623365825@nixpkgs.nixlore.dev>
References: <116365@nixpkgs.nixlore.dev> <116365.rc623365825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116365#discussion_r630528265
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

That sounds good. Feel free to ping me if you end up working on it. Don't stress yourself about it though :)
