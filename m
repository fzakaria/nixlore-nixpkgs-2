From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.forecast-solar: 1.3.1 -> 2.0.0
Date: Thu, 22 Jul 2021 18:11:03 +0000
Message-ID: <131041.c885128019@nixpkgs.nixlore.dev>
In-Reply-To: <131041@nixpkgs.nixlore.dev>
References: <131041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131041#issuecomment-885128019
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can you fix python38?
```
building '/nix/store/p3xhmx03rcwnaw9camr3l6pgp6fcra90-python3.8-forecast-solar-2.0.0.drv'...
builder for '/nix/store/p3xhmx03rcwnaw9camr3l6pgp6fcra90-python3.8-forecast-solar-2.0.0.drv' failed with exit code 1; last 10 log lines:
  adding 'forecast_solar-0.0.0.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/source/dist /build/source
  Processing ./forecast_solar-0.0.0-py3-none-any.whl
  Requirement already satisfied: aiohttp>=3.0.0 in /nix/store/pf7sm0z58m03yc5jib2lrxpdvmk7r0ix-python3.8-aiohttp-3.7.4.post0/lib/python3.8/site-packages (from forecast-solar==0.0.0) (3.7.4.post0)
  ERROR: Could not find a version that satisfies the requirement backports.zoneinfo; python_version < "3.9" (from forecast-solar)
  ERROR: No matching distribution found for backports.zoneinfo; python_version < "3.9"
cannot build derivation '/nix/store/wzhx8x79pq9s24qy6xnykji66f27xaib-review-shell.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wzhx8x79pq9s24qy6xnykji66f27xaib-review-shell.drv' failed
```
