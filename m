From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hdate: init 0.10.2
Date: Thu, 22 Apr 2021 18:40:41 +0000
Message-ID: <120250.c825094115@nixpkgs.nixlore.dev>
In-Reply-To: <120250@nixpkgs.nixlore.dev>
References: <120250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120250#issuecomment-825094115
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing to solve:
```bash
builder for '/nix/store/l904an6fl3aik0b312rx6sh67g6l1wak-python3.8-hdate-0.10.2.drv' failed with exit code 1; last 10 log lines:
  Successfully built hdate
  Finished creating a wheel...
  Finished executing pipBuildPhase
  installing
  Executing pipInstallPhase
  /build/source/dist /build/source
  Processing ./hdate-0.10.0-py2.py3-none-any.whl
  Requirement already satisfied: pytz<2022,>=2021 in /nix/store/wp2x28vy8a6mqim5sxwfzlgyy17lm1qv-python3.8-pytz-2021.1/lib/python3.8/site-packages (from hdate==0.10.0) (2021.1)
  ERROR: Could not find a version that satisfies the requirement astral<3.0,>=2.2; python_version >= "3.6" and python_version < "4.0" (from hdate)
  ERROR: No matching distribution found for astral<3.0,>=2.2; python_version >= "3.6" and python_version < "4.0"
cannot build derivation '/nix/store/nb8kd0gpwb6xk1zjy5g62m3hk9pk9z77-homeassistant-2021.4.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kr3809948zffxs627qk41md8665gl97y-env.drv': 1 dependencies couldn't be built
```
There seem to be a version mismatch (0.10.0 instead of 0.10.2).
