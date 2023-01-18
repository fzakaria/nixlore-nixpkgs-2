From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: implement more derivations
Date: Wed, 18 Jan 2023 12:44:39 +0000
Message-ID: <206995.rc1073487481@nixpkgs.nixlore.dev>
In-Reply-To: <206995.rc1071200486@nixpkgs.nixlore.dev>
References: <206995@nixpkgs.nixlore.dev> <206995.rc1071200486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206995#discussion_r1073487481
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/migraphx/default.nix b/pkgs/development/libraries/migraphx/default.nix
> @@ -0,0 +1,161 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    cmake
> +    rocm-cmake
> +    hip
> +    clang-tools-extra
> +    cppcheck

Doesn't seem it can be disabled. Bummer https://github.com/RadeonOpenCompute/rocm-cmake/blob/develop/share/rocm/cmake/ROCMCppCheck.cmake#L50
