From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plzip: init at 1.10
Date: Sun, 21 Aug 2022 19:26:40 +0000
Message-ID: <187539.rc950889596@nixpkgs.nixlore.dev>
In-Reply-To: <187539.patch.46ad5d792c41@nixpkgs.nixlore.dev>
References: <187539@nixpkgs.nixlore.dev> <187539.patch.46ad5d792c41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187539#discussion_r950889596
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/plzip/default.nix b/pkgs/tools/compression/plzip/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  nativeBuildInputs = [ lzip texinfo ];
> +  buildInputs = [ lzlib ];
> +
> +  src = fetchurl {
> +    url = "mirror://savannah/lzip/plzip/plzip-${version}.tar.lz";
> +    sha256 = "62f16a67be0dabf0da7fd1cb7889fe5bfae3140cea6cafa1c39e7e35a5b3c661";
> +  };

```suggestion
  src = fetchurl {
    url = "mirror://savannah/lzip/plzip/plzip-${version}.tar.lz";
    sha256 = "62f16a67be0dabf0da7fd1cb7889fe5bfae3140cea6cafa1c39e7e35a5b3c661";
  };

  nativeBuildInputs = [ lzip texinfo ];
  buildInputs = [ lzlib ];
```
