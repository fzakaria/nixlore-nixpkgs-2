From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tts: 0.13.2 -> 0.13.3
Date: Sat, 22 Apr 2023 19:53:27 +0000
Message-ID: <227656.rc1174456182@nixpkgs.nixlore.dev>
In-Reply-To: <227656.patch.6abcef4a82db@nixpkgs.nixlore.dev>
References: <227656@nixpkgs.nixlore.dev> <227656.patch.6abcef4a82db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227656#discussion_r1174456182
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bnunicodenormalizer/default.nix b/pkgs/development/python-modules/bnunicodenormalizer/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    hash = "sha256-qVC6+0SnAs25DFzKPHFUOoYPlrRvkGWFptjIVom8wJM=";
> +  };
> +
> +  pythonImportsCheck = [ "bnunicodenormalizer" ];
> +
> +  meta = with lib; {
> +    description = "Bangla Unicode Normalization Toolkit";
> +    homepage = "https://pypi.org/project/bnunicodenormalizer/";

```suggestion
    homepage = "https://github.com/mnansary/bnUnicodeNormalizer";
```
