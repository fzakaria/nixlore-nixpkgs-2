From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.asgi-csrf: Enable more tests
Date: Thu, 11 Aug 2022 21:23:11 +0000
Message-ID: <186082.c1212507593@nixpkgs.nixlore.dev>
In-Reply-To: <186082@nixpkgs.nixlore.dev>
References: <186082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186082#issuecomment-1212507593
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos x86_64:
```
builder for '/nix/store/kf9aic10899cxff2g0r4f3ha5maflp07-python3.9-asgi-lifespan-1.0.1.drv' failed with exit code 2; last 10 log lines:
      return _bootstrap._gcd_import(name[level:], package, level)
  tests/test_manager.py:5: in <module>
      from starlette.routing import Router
  /nix/store/rzviw46z1bfc26cb8wwck3m7srcw7pah-python3.9-starlette-0.20.4/lib/python3.9/site-packages/starlette/routing.py:13: in <module>
      from starlette.concurrency import run_in_threadpool
  /nix/store/rzviw46z1bfc26cb8wwck3m7srcw7pah-python3.9-starlette-0.20.4/lib/python3.9/site-packages/starlette/concurrency.py:11: in <module>
      from typing_extensions import ParamSpec
  E   ModuleNotFoundError: No module named 'typing_extensions'
  !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
  =============================== 1 error in 0.21s ===============================
```
It's important to run a tool like `nixpkgs-review` before you open a PR for review.
