From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aws-sdk-cpp: 1.9.294 -> 1.10.2
Date: Sun, 13 Nov 2022 10:31:48 +0000
Message-ID: <200433.rc1020878798@nixpkgs.nixlore.dev>
In-Reply-To: <200433.patch.2b2e1801ec2c@nixpkgs.nixlore.dev>
References: <200433@nixpkgs.nixlore.dev> <200433.patch.2b2e1801ec2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200433#discussion_r1020878798
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -29,6 +29,11 @@ let
>      requiredSystemFeatures = null;
>    });
>  
> +  libstore-link-to-aws-crt-cpp-patch = fetchpatch {
> +    url = "https://github.com/NixOS/nix/pull/7294/commits/07f2cb1e8f03784041475c27c2ba0aac7be6c0b7";

```suggestion
    url = "https://github.com/NixOS/nix/pull/7294/commits/07f2cb1e8f03784041475c27c2ba0aac7be6c0b7.patch";
```
and update sha256
