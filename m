From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow-lite: init at 2.5.0
Date: Sun, 21 Mar 2021 03:56:10 +0000
Message-ID: <96001.rc598216357@nixpkgs.nixlore.dev>
In-Reply-To: <96001.patch.de470025e57d@nixpkgs.nixlore.dev>
References: <96001@nixpkgs.nixlore.dev> <96001.patch.de470025e57d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96001#discussion_r598216357
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tensorflow-lite/default.nix b/pkgs/development/libraries/science/math/tensorflow-lite/default.nix
> @@ -0,0 +1,182 @@
> [...]
> +    patches = [
> +      ./eigen_include_dir.patch
> +      (
> +        fetchpatch {
> +          url = "https://raw.githubusercontent.com/tensorflow/tensorflow/${tensorflow-commit}/third_party/eigen3/gpu_packet_math.patch";
> +          sha256 = "08aqlvhg25vv7pp5drdwgmm6b3zw8x1f66kxxfq7pky9lwh2g36r";
> +        }
> +      )

```suggestion
      (fetchpatch {
        url = "https://raw.githubusercontent.com/tensorflow/tensorflow/${tensorflow-commit}/third_party/eigen3/gpu_packet_math.patch";
        sha256 = "08aqlvhg25vv7pp5drdwgmm6b3zw8x1f66kxxfq7pky9lwh2g36r";
      })
```
