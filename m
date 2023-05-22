From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Mon, 22 May 2023 18:11:03 +0000
Message-ID: <217428.rc1200866430@nixpkgs.nixlore.dev>
In-Reply-To: <217428@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1200866430
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/emscripten/emscripten.nix b/pkgs/development/compilers/emscripten/emscripten.nix
> @@ -0,0 +1,136 @@
> [...]
> +      libGL libal libhtml5 libstubs-debug libnoexit \
> +      libc-debug libdlmalloc libcompiler_rt libsockets \
> +      struct_info libwasmfs-debug libc++-noexcept \
> +      libc++abi-debug-noexcept
> +
> +    export EM_FROZEN_CACHE=1
> +
> +    export PYTHON=${python3}/bin/python

```suggestion
    export PYTHON=${python3.forBuild}/bin/python
```
