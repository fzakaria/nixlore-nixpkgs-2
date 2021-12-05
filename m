From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaitai-struct-compiler: init at 0.9
Date: Sun, 05 Dec 2021 23:18:06 +0000
Message-ID: <148774.rc762631233@nixpkgs.nixlore.dev>
In-Reply-To: <148774.r823447061@nixpkgs.nixlore.dev>
References: <148774@nixpkgs.nixlore.dev> <148774.r823447061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148774#discussion_r762631233
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/kaitai_struct/default.nix b/pkgs/development/compilers/kaitai_struct/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +, sbt-with-scala-native
> +, openjdk8
> +, makeWrapper
> +}:
> +
> +
> +stdenv.mkDerivation rec {
> +  pname = "kaitai_struct_compiler";

Shouldn't this be hyphenated instead?

Upstream .deb is called `kaitai-struct-compiler`: [source](https://kaitai.io/#download)
