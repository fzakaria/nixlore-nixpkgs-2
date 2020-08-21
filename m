From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kimg: init at 0.3.0
Date: Fri, 21 Aug 2020 15:41:03 +0000
Message-ID: <95890.rc474777721@nixpkgs.nixlore.dev>
In-Reply-To: <95890.patch.a105fd3820f7@nixpkgs.nixlore.dev>
References: <95890@nixpkgs.nixlore.dev> <95890.patch.a105fd3820f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95890#discussion_r474777721
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/kimg/default.nix b/pkgs/development/tools/misc/kimg/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, fetchFromGitHub, cmake, asciidoc, libxslt, docbook_xsl, imagemagick7Big, pkgconfig}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "kimg";
> +

```suggestion
```
