From: "13r0ck" <13r0ck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] popsicle: init at unstable-2021-12-20
Date: Mon, 03 Jan 2022 23:48:44 +0000
Message-ID: <152856.rc777757607@nixpkgs.nixlore.dev>
In-Reply-To: <152856.rc776999363@nixpkgs.nixlore.dev>
References: <152856@nixpkgs.nixlore.dev> <152856.rc776999363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152856#discussion_r777757607
X-GitHub-Login: 13r0ck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/popsicle/default.nix b/pkgs/tools/misc/popsicle/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +, gdk-pixbuf
> +, gtk3
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "popsicle";
> +  version = "b02ebf5f2e6c18777453ca9a144d69689a6fa901";
> +  src = fetchFromGitHub {

We have to use a relatively new commit, because all recent releases of popsicle don't actually build... Not just don't build in nix, they just don't compile anywhere

I did test all features of popsicle/popsicle-gtk on this commit and they work correctly.

The version and Sha should be fixed in the newest commit.
