From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update JAX
Date: Sun, 11 Jun 2023 18:15:09 +0000
Message-ID: <227145.c1586272359@nixpkgs.nixlore.dev>
In-Reply-To: <227145@nixpkgs.nixlore.dev>
References: <227145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227145#issuecomment-1586272359
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is amazing work, do you need any help push it over the line?

Thank you ! It has been a team effort :)
Currently, the last blocker that we have is the CUDA-enabled `jaxlib` source build.
Indeed, building `python3Packages.jaxlibWithCuda` leads to the following error:
```
src/main/tools/process-wrapper-legacy.cc:80: "execvp(external/local_config_cuda/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc, ...)": No such file or directory
```

Any help would be greatly appreciated :)
