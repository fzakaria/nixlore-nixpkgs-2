From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pikchr: init at unstable-2021-04-07
Date: Sat, 10 Apr 2021 15:00:36 +0000
Message-ID: <119006.rc611055178@nixpkgs.nixlore.dev>
In-Reply-To: <119006.patch.b1708d4cb512@nixpkgs.nixlore.dev>
References: <119006@nixpkgs.nixlore.dev> <119006.patch.b1708d4cb512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119006#discussion_r611055178
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pikchr/default.nix b/pkgs/tools/graphics/pikchr/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://pikchr.org/home/tarball/90b6d5b4a3834ff0/pikchr.tar.gz";
> +    sha256 = "1cqpnljy12gl82rcbb7mwhgv9szcliwkbwwh67hzdv020h1scxym";
> +  };
> +
> +  # can't open generated html files
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
