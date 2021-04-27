From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: 3.0.0 -> 4.0.0
Date: Tue, 27 Apr 2021 12:51:05 +0000
Message-ID: <120854.rc621177075@nixpkgs.nixlore.dev>
In-Reply-To: <120854.patch.f5704c862d31@nixpkgs.nixlore.dev>
References: <120854@nixpkgs.nixlore.dev> <120854.patch.f5704c862d31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120854#discussion_r621177075
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xsimd/default.nix b/pkgs/development/libraries/xsimd/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  checkTarget = "xtest";
> +
> +  meta = with lib; {
> +    description    = "C++ wrappers for SIMD intrinsics";
> +    homepage       = "https://github.com/xtensor-stack/xsimd";
> +    license        = licenses.bsd3;
> +    maintainers    = with maintainers; [ tobim ];
> +    platforms      = platforms.all;

```suggestion
    description = "C++ wrappers for SIMD intrinsics";
    homepage = "https://github.com/xtensor-stack/xsimd";
    license = licenses.bsd3;
    maintainers = with maintainers; [ tobim ];
    platforms = platforms.all;
```
