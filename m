From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.tensorflow: 2.4.2 -> 2.6.0
Date: Wed, 29 Sep 2021 22:01:01 +0000
Message-ID: <137069.rc718915340@nixpkgs.nixlore.dev>
In-Reply-To: <137069.patch.947dc6cbc015@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev> <137069.patch.947dc6cbc015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069#discussion_r718915340
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clang/default.nix b/pkgs/development/python-modules/clang/default.nix
> @@ -0,0 +1,12 @@
> [...]
> +  # Used by tensorflow 2.6.0
> +  clang_5 = self.callPackage ./common.nix {
> +    version = "5.0";
> +    sha256 = "sha256:0fiklmj68x078hzaap46q8jq691f21hzsbyl8idml8m0xnbsxk6f";
> +  };
> +  clang_11 = self.callPackage ./common.nix {
> +    version = "11.0";
> +    sha256 = "sha256:1igqqvnm3yrzy08fz9sszn1r9hr0jkhhms4pzcgckr8zbd3ycf7q";

```suggestion
    sha256 = "0fiklmj68x078hzaap46q8jq691f21hzsbyl8idml8m0xnbsxk6f";
  };
  clang_11 = self.callPackage ./common.nix {
    version = "11.0";
    sha256 = "1igqqvnm3yrzy08fz9sszn1r9hr0jkhhms4pzcgckr8zbd3ycf7q";
```
