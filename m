From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysam: add libdeflate and enable tests
Date: Sat, 17 Oct 2020 15:29:53 +0000
Message-ID: <100823.rc506954107@nixpkgs.nixlore.dev>
In-Reply-To: <100823.patch.b6bd16830c51@nixpkgs.nixlore.dev>
References: <100823@nixpkgs.nixlore.dev> <100823.patch.b6bd16830c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100823#discussion_r506954107
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysam/default.nix b/pkgs/development/python-modules/pysam/default.nix
> @@ -27,17 +28,49 @@ buildPythonPackage rec {
> [...]
> +    curl
> +    cython
> +    libdeflate
> +    lzma
> +    zlib
> +  ];
>  
>    checkInputs = [ pytest bcftools htslib ];

```suggestion
  checkInputs = [ pytestCheckHook bcftools htslib ];
```
