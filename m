From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyquil: 3.0.0 -> 3.0.1
Date: Fri, 29 Oct 2021 17:14:29 +0000
Message-ID: <143699.r793282155@nixpkgs.nixlore.dev>
In-Reply-To: <143699@nixpkgs.nixlore.dev>
References: <143699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143699#pullrequestreview-793282155
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails to build
```
error: builder for '/nix/store/xg78lj2khsp47sz94lzws7nijnajb8ah-python3.8-pyquil-3.0.1.drv' failed with exit code 1;
       last 10 log lines:
       > Successfully built pyquil
       > Removed build tracker: '/build/pip-req-tracker-sxajra5f'
       > Finished creating a wheel...
       > Finished executing pipBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./pyquil-3.0.1-py3-none-any.whl
       > ERROR: Could not find a version that satisfies the requirement qcs-api-client<0.9.0,>=0.8.0 (from pyquil) (from versions: none)
       > ERROR: No matching distribution found for qcs-api-client<0.9.0,>=0.8.0
       For full logs, run 'nix log /nix/store/xg78lj2khsp47sz94lzws7nijnajb8ah-python3.8-pyquil-3.0.1.drv'.
```
