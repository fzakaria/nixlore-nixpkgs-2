From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update JAX
Date: Mon, 15 May 2023 15:57:35 +0000
Message-ID: <227145.c1548128232@nixpkgs.nixlore.dev>
In-Reply-To: <227145@nixpkgs.nixlore.dev>
References: <227145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227145#issuecomment-1548128232
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What builds and what does not:

- [x] `ml-dtypes`
- [x] `jaxlib-bin`
- [x] `jaxlibWithoutCuda`
- [ ] `jaxlibWithCuda`
```
src/main/tools/process-wrapper-legacy.cc:80: "execvp(external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc, ...)": No such file or directory
```
- [ ] `jax` -> Seems like it builds but cannot import it...
```
ImportError: libprotobuf.so.31: cannot open shared object file: No such file or directory
```
