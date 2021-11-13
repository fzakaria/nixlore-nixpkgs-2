From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpython: 3.9.6 -> 3.9.8; init at 3.11.0a2
Date: Sat, 13 Nov 2021 15:31:52 +0000
Message-ID: <145752.c968086276@nixpkgs.nixlore.dev>
In-Reply-To: <145752@nixpkgs.nixlore.dev>
References: <145752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145752#issuecomment-968086276
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: builder for '/nix/store/09pjw35sjqgkjgy020awzgajdmih4qjn-python3.9-mypy-0.812.drv' failed with exit code 1;
>        last 10 log lines:
>        > Finished executing setuptoolsBuildPhase
>        > installing
>        > Executing pipInstallPhase
>        > /build/mypy-0.812/dist /build/mypy-0.812
>        > Processing ./mypy-0.812-cp39-cp39-linux_x86_64.whl
>        > Requirement already satisfied: typing-extensions>=3.7.4 in /nix/store/wq18myfj1mnscqd5l8m4r2pqbk1gdvhi-python3.9-typing_extensions-3.10.0.2/lib/python3.9/site-packages (from mypy==0.812) (3.10.0.2)
>        > Requirement already satisfied: mypy-extensions<0.5.0,>=0.4.3 in /nix/store/z4wm3cc2qqfa75lpm61sylxq1sljbmqd-python3.9-mypy-extensions-0.4.3/lib/python3.9/site-packages (from mypy==0.812) (0.4.3)
>        > ERROR: Could not find a version that satisfies the requirement typed-ast<1.5.0,>=1.4.0 (from mypy) (from versions: none)
>        > ERROR: No matching distribution found for typed-ast<1.5.0,>=1.4.0
>        > builder for '/nix/store/09pjw35sjqgkjgy020awzgajdmih4qjn-python3.9-mypy-0.812.drv' failed with exit code 1
> ```
>
> There is no mypy release that allows `typed-ast==1.5.0`. Also we are somewhat behind on mypy releases.
>
> **Stuck!**

Maybe we can pick this patch here: https://github.com/python/mypy/pull/11531

Looks safe(ish).
