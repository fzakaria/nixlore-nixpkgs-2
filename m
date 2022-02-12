From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.jax: 0.2.28 -> 0.3.0
Date: Sat, 12 Feb 2022 01:52:10 +0000
Message-ID: <159099.c1036937001@nixpkgs.nixlore.dev>
In-Reply-To: <159099@nixpkgs.nixlore.dev>
References: <159099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159099#issuecomment-1036937001
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

elegy failure is unrelated:
```
builder for '/nix/store/anxmyb0011g41krphyxb5jidl9rvarn9-python3.9-elegy-0.8.4.drv' failed with exit code 1; last 10 log lines:
  Successfully built elegy
  Finished creating a wheel...
  Finished executing pipBuildPhase
  installing
  Executing pipInstallPhase
  /build/source/dist /build/source
  Processing ./elegy-0.8.4-py3-none-any.whl
  Requirement already satisfied: tensorboardx<3.0,>=2.1 in /nix/store/vfpnjl9hnrlpd5pf90ibp5zavywm7pqi-python3.9-tensorboardx-2.4/lib/python3.9/site-packages (from elegy==0.8.4) (2.4)
  ERROR: Could not find a version that satisfies the requirement cloudpickle<2.0.0,>=1.5.0 (from elegy) (from versions: none)
  ERROR: No matching distribution found for cloudpickle<2.0.0,>=1.5.0
cannot build derivation '/nix/store/2shnhq0f7cxx7gk4f8fjxqasbm82vpql-review-shell.drv': 1 dependencies couldn't be built
```
This PR is ready for review.
