From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmvg: 2.0 -> unstable-2022-12-30
Date: Thu, 19 Jan 2023 18:58:03 +0000
Message-ID: <211560.rc1081693831@nixpkgs.nixlore.dev>
In-Reply-To: <211560.patch.f015b5025ef5@nixpkgs.nixlore.dev>
References: <211560@nixpkgs.nixlore.dev> <211560.patch.f015b5025ef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211560#discussion_r1081693831
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmvg/default.nix b/pkgs/applications/science/misc/openmvg/default.nix
> @@ -14,8 +14,8 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "openmvg";
>      repo = "openmvg";
> -    rev = "v${version}";
> -    sha256 = "sha256-6F/xUgZpqY+v6CpwTBhIXI4JdT8HVB0P5JzOL66AVd8=";
> +    rev = "e1bbfe801986cd7171f36443a1573b0f69f3702d";

Change version string to `unstable-YYYY-MM-DD` (the date of the rev you are using here).
