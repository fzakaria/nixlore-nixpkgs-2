From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plzip: init at 1.10
Date: Sun, 21 Aug 2022 19:26:52 +0000
Message-ID: <187539.rc950889619@nixpkgs.nixlore.dev>
In-Reply-To: <187539.patch.46ad5d792c41@nixpkgs.nixlore.dev>
References: <187539@nixpkgs.nixlore.dev> <187539.patch.46ad5d792c41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187539#discussion_r950889619
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/plzip/default.nix b/pkgs/tools/compression/plzip/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with lib; {
> +    homepage = "https://www.nongnu.org/lzip/plzip.html";
> +    description =
> +      "A massively parallel lossless data compressor based on the lzlib compression library";

```suggestion
    description = "A massively parallel lossless data compressor based on the lzlib compression library";
```
