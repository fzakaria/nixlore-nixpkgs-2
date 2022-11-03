From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saga: 7.9.1 -> 8.4.0
Date: Thu, 03 Nov 2022 23:08:44 +0000
Message-ID: <198075.rc1013475640@nixpkgs.nixlore.dev>
In-Reply-To: <198075.patch.8af76d9ec467@nixpkgs.nixlore.dev>
References: <198075@nixpkgs.nixlore.dev> <198075.patch.8af76d9ec467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198075#discussion_r1013475640
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/saga/default.nix b/pkgs/applications/gis/saga/default.nix
> @@ -31,32 +31,29 @@
> [...]
> -    sha256 = "sha256-Jq1LhBSeJuq9SlNl/ko5I8+jnjZnLMfGYNNUnzVWo7w=";
> +    sha256 = "sha256-v6DPwV20fcsznrEaFJk0/ewU4z3cTjzYYuLkyMwSLV0=";
>    };
>  
> +  sourceRoot = "saga-${version}/saga-gis";
> +
>    nativeBuildInputs = [
>      # Upstream's gnerated ./configure is not reliable

```suggestion
```
This comment doesn't make sense if we're building with cmake.
