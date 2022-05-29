From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [22.05] backport python39Packages.numba-scipy: update stale substituteInPlace
Date: Sun, 29 May 2022 12:52:44 +0000
Message-ID: <175286.c1140443359@nixpkgs.nixlore.dev>
In-Reply-To: <175286@nixpkgs.nixlore.dev>
References: <175286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175286#issuecomment-1140443359
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/k5j9k8lx8z19jj6h93fcjn4cqbrbw0r1-python3.10-graspologic-1.0.0.drv' failed with exit code 1;
       last 10 log lines:
       > removing build/bdist.linux-x86_64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./graspologic-1.0.0-py3-none-any.whl
       > ERROR: Could not find a version that satisfies the requirement beartype>=0.10.0 (from graspologic) (from versions: none)
       > ERROR: No matching distribution found for beartype>=0.10.0
       >
       > builder for '/nix/store/k5j9k8lx8z19jj6h93fcjn4cqbrbw0r1-python3.10-graspologic-1.0.0.drv' failed with exit code 1
       For full logs, run 'nix log /nix/store/k5j9k8lx8z19jj6h93fcjn4cqbrbw0r1-python3.10-graspologic-1.0.0.drv'.
```

```
error: builder for '/nix/store/dd59iz763as2404swdaq96bnilmzq1xg-python3.9-graspologic-1.0.0.drv' failed with exit code 1;
       last 10 log lines:
       > removing build/bdist.linux-x86_64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./graspologic-1.0.0-py3-none-any.whl
       > ERROR: Could not find a version that satisfies the requirement graspologic-native>=1.1.1 (from graspologic) (from versions: none)
       > ERROR: No matching distribution found for graspologic-native>=1.1.1
       >
       > builder for '/nix/store/dd59iz763as2404swdaq96bnilmzq1xg-python3.9-graspologic-1.0.0.drv' failed with exit code 1
       For full logs, run 'nix log /nix/store/dd59iz763as2404swdaq96bnilmzq1xg-python3.9-graspologic-1.0.0.drv'.
```

Has been marked broken due to missing `graspologic-native` dependency on master, but not on release-22.05
