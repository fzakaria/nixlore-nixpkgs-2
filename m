From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensycl: init at 0.9.4
Date: Wed, 21 Jun 2023 18:46:29 +0000
Message-ID: <236274.rc1237439934@nixpkgs.nixlore.dev>
In-Reply-To: <236274.patch.925cfb87a335@nixpkgs.nixlore.dev>
References: <236274@nixpkgs.nixlore.dev> <236274.patch.925cfb87a335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236274#discussion_r1237439934
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/opensycl/default.nix b/pkgs/development/compilers/opensycl/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  inherit postFixup;
> +
> +  meta = {
> +    homepage = "https://github.com/OpenSYCL/OpenSYCL";
> +    description = "Multi-backend implementation of SYCL for CPUs and GPUs";
> +    maintainers = [ ];
> +    license = lib.licenses.bsd2;
> +    platforms = lib.platforms.all;

I think you can remove this, should be the default.
```suggestion
```
