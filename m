From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: implement more derivations
Date: Mon, 16 Jan 2023 12:44:32 +0000
Message-ID: <206995.rc1071200486@nixpkgs.nixlore.dev>
In-Reply-To: <206995.patch.6e5020704269@nixpkgs.nixlore.dev>
References: <206995@nixpkgs.nixlore.dev> <206995.patch.6e5020704269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206995#discussion_r1071200486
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

Isn't cppcheck a lint tool?
