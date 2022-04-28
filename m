From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow: init at 1.6.4
Date: Thu, 28 Apr 2022 09:41:10 +0000
Message-ID: <167727.rc860690859@nixpkgs.nixlore.dev>
In-Reply-To: <167727.patch.4c5591606cf0@nixpkgs.nixlore.dev>
References: <167727@nixpkgs.nixlore.dev> <167727.patch.4c5591606cf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167727#discussion_r860690859
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/sparrow/openimajgrabber.nix b/pkgs/applications/blockchains/sparrow/openimajgrabber.nix
> @@ -0,0 +1,37 @@
> [...]
> +, fetchurl
> +, libv4l
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "openimajgrabber";
> +  version = "1.3.10";
> +
> +  src = fetchurl {

Please use `fetchFromGitHub`
