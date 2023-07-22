From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rauth: init at 0.7.2
Date: Sat, 22 Jul 2023 04:21:35 +0000
Message-ID: <242558.rc1271241682@nixpkgs.nixlore.dev>
In-Reply-To: <242558.patch.57e49fa10572@nixpkgs.nixlore.dev>
References: <242558@nixpkgs.nixlore.dev> <242558.patch.57e49fa10572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242558#discussion_r1271241682
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rauth/default.nix b/pkgs/development/python-modules/rauth/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    hash = "sha256-wRKZbxZCEfihOaJM8sk8438LE++KJWxdOGImpL1gHa4=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      name = "fix-pycrypdodome-replacement-for-pycrypto.patch";
> +      url = "https://github.com/litl/rauth/commit/7fb3b7bf1a1869a52cf59ee3eb607d318e97265c.patch";
> +      sha256 = "sha256-jiAIw+VQ2d/bkm2brqfY1RUrNGf+lsMPnoI91gGUS6o=";

```suggestion
      hash = "sha256-jiAIw+VQ2d/bkm2brqfY1RUrNGf+lsMPnoI91gGUS6o=";
```
