From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/21]_rocm-related:_5.4.0_=E2=86=92_5.4.1_&_various?= =?utf-8?q?_fixes/changes?=
Date: Fri, 16 Dec 2022 19:21:01 +0000
Message-ID: <206421.rc1051081933@nixpkgs.nixlore.dev>
In-Reply-To: <206421@nixpkgs.nixlore.dev>
References: <206421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206421#discussion_r1051081933
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/hip/hip-common.nix b/pkgs/development/compilers/hip/hip-common.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "C++ Heterogeneous-Compute Interface for Portability";
> +    homepage = "https://github.com/ROCm-Developer-Tools/HIP";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ lovesegfault ] ++ teams.rocm.members;
> +    platforms = platforms.linux;
> +    broken = finalAttrs.version != stdenv.cc.version;

I am not sure if broken is actual correct here but I don't really have a better suggestion right now.
