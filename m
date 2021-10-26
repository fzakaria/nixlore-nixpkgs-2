From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyjet: 1.6.0 -> 1.8.2
Date: Tue, 26 Oct 2021 06:56:50 +0000
Message-ID: <142921.c951617543@nixpkgs.nixlore.dev>
In-Reply-To: <142921@nixpkgs.nixlore.dev>
References: <142921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142921#issuecomment-951617543
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 142921` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python38Packages.pyjet

  1 package built:

- python39Packages.pyjet
```bash
builder for '/nix/store/310rw0jx5gd1i9hkqp307zy56gk207kl-python3.8-pyjet-1.8.2.drv' failed with exit code 1; last 10 log lines:
  adding 'pyjet-1.8.2.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/source/dist /build/source
  Processing ./pyjet-1.8.2-cp38-cp38-linux_x86_64.whl
  Requirement already satisfied: numpy>=1.13.3 in /nix/store/j5qi52a2aaz7kh3h71flnnzynvvj4jbv-python3.8-numpy-1.21.2/lib/python3.8/site-packages (from pyjet==1.8.2) (1.21.2)
  ERROR: Could not find a version that satisfies the requirement importlib-resources>=1.1; python_version < "3.9" (from pyjet) (from versions: none)
  ERROR: No matching distribution found for importlib-resources>=1.1; python_version < "3.9"
```
