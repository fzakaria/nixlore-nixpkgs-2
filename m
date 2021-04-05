From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] meme-suite: init at 5.1.1
Date: Mon, 05 Apr 2021 15:04:38 +0000
Message-ID: <118603.rc607139333@nixpkgs.nixlore.dev>
In-Reply-To: <118603.patch.a0a1381f4c1e@nixpkgs.nixlore.dev>
References: <118603@nixpkgs.nixlore.dev> <118603.patch.a0a1381f4c1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118603#discussion_r607139333
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/meme-suite/default.nix b/pkgs/applications/science/biology/meme-suite/default.nix
> @@ -0,0 +1,21 @@
> +{stdenv, fetchurl, python3, perl, glibc, zlib }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "meme-suite";
> +  version = "5.1.1";
> +
> +  src = fetchurl {
> +    url = "http://meme-suite.org/meme-software/5.1.1/meme-5.1.1.tar.gz";

```suggestion
    url = "http://meme-suite.org/meme-software/${version}/meme-${version}.tar.gz";
```
