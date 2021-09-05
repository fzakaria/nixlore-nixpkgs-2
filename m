From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nimpackages / buildNimPackage
Date: Sun, 05 Sep 2021 01:18:54 +0000
Message-ID: <136489.rc702348264@nixpkgs.nixlore.dev>
In-Reply-To: <136489.patch.323c503cbabc@nixpkgs.nixlore.dev>
References: <136489@nixpkgs.nixlore.dev> <136489.patch.323c503cbabc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136489#discussion_r702348264
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/mosdepth/default.nix b/pkgs/applications/science/biology/mosdepth/default.nix
> @@ -1,23 +1,9 @@
> [...]
> -  docopt = fetchFromGitHub {
> -    owner = "docopt";
> -    repo = "docopt.nim";
> -    rev = "v0.6.7";
> -    sha256 = "1ga7ckg21fzwwvh26jp2phn2h3pvkn8g8sm13dxif33rp471bv37";
> -  };
> -
> -in stdenv.mkDerivation rec {

I'm happy to continue maintaining these dependencies.
