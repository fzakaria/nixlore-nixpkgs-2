From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmark-gfm: init at 0.29.0.gfm.0
Date: Mon, 07 Dec 2020 12:42:05 +0000
Message-ID: <103809.rc537476074@nixpkgs.nixlore.dev>
In-Reply-To: <103809.patch.b20fa360b0b6@nixpkgs.nixlore.dev>
References: <103809@nixpkgs.nixlore.dev> <103809.patch.b20fa360b0b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103809#discussion_r537476074
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cmark-gfm/default.nix b/pkgs/development/libraries/cmark-gfm/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchFromGitHub, cmake }:
> +stdenv.mkDerivation rec {
> +  pname = "cmark-gfm";
> +  version = "0.29.0.gfm.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "github";
> +    repo = "cmark-gfm";

```suggestion
    repo = pname;
```
