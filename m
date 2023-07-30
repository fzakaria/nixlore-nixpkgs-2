From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.flax: fix build
Date: Sun, 30 Jul 2023 23:11:50 +0000
Message-ID: <245792.rc1278634678@nixpkgs.nixlore.dev>
In-Reply-To: <245792.patch.ef573449913f@nixpkgs.nixlore.dev>
References: <245792@nixpkgs.nixlore.dev> <245792.patch.ef573449913f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245792#discussion_r1278634678
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorstore/default.nix b/pkgs/development/python-modules/tensorstore/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  pythonImportsCheck = [ "tensorstore" ];
> +
> +  meta = with lib; {
> +    description = "Library for reading and writing large multi-dimensional arrays";
> +    homepage = "https://google.github.io/tensorstore";
> +    changelog = "https://github.com/google/tensorstore/releases/tag/v${version}";
> +    license = licenses.asl20;

```suggestion
    license = licenses.asl20;
    sourceProvenance = [ sourceTypes.binaryNativeCode ];
```
