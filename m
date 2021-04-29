From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] subversion: 1.12.2 -> 1.14.1
Date: Thu, 29 Apr 2021 16:33:30 +0000
Message-ID: <120731.rc623214059@nixpkgs.nixlore.dev>
In-Reply-To: <120731.patch.e097d99f0daf@nixpkgs.nixlore.dev>
References: <120731@nixpkgs.nixlore.dev> <120731.patch.e097d99f0daf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120731#discussion_r623214059
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/py3c/default.nix b/pkgs/development/libraries/py3c/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "04i2z7hrig78clc59q3i1z2hh24g7z1bfvxznlzxv00d4s57nhpi";
> +  };
> +
> +  makeFlags = [
> +    "prefix=${placeholder "out"}"
> +  ];
> +

```suggestion

  doCheck = true;
  
  checkInputs = [
    python2
    python3
  ];
```
