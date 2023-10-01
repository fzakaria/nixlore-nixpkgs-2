From: "mbalatsko" <mbalatsko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dtaidistance: init at 2.3.10
Date: Sun, 01 Oct 2023 18:11:31 +0000
Message-ID: <257845.rc1342169203@nixpkgs.nixlore.dev>
In-Reply-To: <257845.patch.c8a72f1dbf4f@nixpkgs.nixlore.dev>
References: <257845@nixpkgs.nixlore.dev> <257845.patch.c8a72f1dbf4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257845#discussion_r1342169203
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dtaidistance/default.nix b/pkgs/development/python-modules/dtaidistance/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  buildInputs = [ llvmPackages.openmp ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://dtaidistance.readthedocs.io";
> +    description = "Time series distances: Dynamic Time Warping (fast DTW implementation in C)";

```suggestion
    description = "Time series distances: Dynamic Time Warping (fast DTW implementation in C)";
    changelog = "https://github.com/wannesm/dtaidistance/releases/tag/${src.rev}";
```
