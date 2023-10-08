From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add libopenraw
Date: Sun, 08 Oct 2023 17:14:34 +0000
Message-ID: <259790.rc1349748449@nixpkgs.nixlore.dev>
In-Reply-To: <259790.patch.efcd1d6e99e4@nixpkgs.nixlore.dev>
References: <259790@nixpkgs.nixlore.dev> <259790.patch.efcd1d6e99e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259790#discussion_r1349748449
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libopenraw/default.nix b/pkgs/development/libraries/libopenraw/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "libopenraw";
> +  version = "0.3.7";
> +
> +  src = fetchurl {
> +    url = "https://libopenraw.freedesktop.org/download/${pname}-${version}.tar.bz2";
> +    sha256 = "5515b2610361ef34580b6b976635119f6dedb4f0a79d54662fa5fe6186a45ed5";

`nix-hash --to-sri --type sha256 5515b2610361ef34580b6b976635119f6dedb4f0a79d54662fa5fe6186a45ed5` or setting `hash = "";` will get you the hash below:

```suggestion
    hash = "sha256-VRWyYQNh7zRYC2uXZjURn23ttPCnnVRmL6X+YYakXtU=";
```
