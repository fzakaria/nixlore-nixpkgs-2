From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bucketstore: init at 0.2.2
Date: Thu, 18 Aug 2022 07:35:00 +0000
Message-ID: <187194.rc948752818@nixpkgs.nixlore.dev>
In-Reply-To: <187194.patch.95b72e4231fa@nixpkgs.nixlore.dev>
References: <187194@nixpkgs.nixlore.dev> <187194.patch.95b72e4231fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187194#discussion_r948752818
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bucketstore/default.nix b/pkgs/development/python-modules/bucketstore/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  doCheck = false;
> +  pythonImportsCheck = [
> +    "bucketstore"
> +  ];
> +
> +  meta = with lib; {
> +    description = "A simple library for interacting with Amazon S3.";
> +    homepage = "https://github.com/jpetrucciani/bucketstore.git";

```suggestion
    homepage = "https://github.com/jpetrucciani/bucketstore";
```
