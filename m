From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.portalocker: 1.7.0 -> 2.2.1
Date: Wed, 24 Mar 2021 05:52:40 +0000
Message-ID: <117444.c805521367@nixpkgs.nixlore.dev>
In-Reply-To: <117444@nixpkgs.nixlore.dev>
References: <117444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117444#issuecomment-805521367
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117444` at fd915be9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- azure-cli <https://gist.github.com/1c34a24dceb7713edf1fecbad0aa3753>
- python38Packages.azure-identity <https://gist.github.com/9c50e44b920fdc9734bbe16b200d48d5>
- python38Packages.msal-extensions <https://gist.github.com/2b55732735ca2e1676603bd5e0566d8b>
- python39Packages.azure-identity <https://gist.github.com/5c55a59094a9842f8641fe99f5dbbafa>
- python39Packages.msal-extensions <https://gist.github.com/a8ab2c9f9c030216cb4e353be43676d2>

  4 packages built successfully:

- python38Packages.applicationinsights
- python38Packages.portalocker
- python39Packages.applicationinsights
- python39Packages.portalocker

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/portalocker/default.nix:1:39:
```
  |
1 | { lib, buildPythonPackage, fetchPypi, fetchpatch
  |                                       ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 117444` at fd915be9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- azure-cli <https://gist.github.com/34a9f5133eab974fb00d1e021a3b733d>
- python38Packages.azure-identity <https://gist.github.com/cfca150742f5ce87fda9af7a3062f5cd>
- python38Packages.msal-extensions <https://gist.github.com/c6a06b5955c215f13d9605774d35c519>
- python39Packages.azure-identity <https://gist.github.com/16c7699f5a4499639449d10f18a967f4>
- python39Packages.msal-extensions <https://gist.github.com/15aa91641c8609fc6f286a23b3cf415a>

  4 packages built successfully:

- python38Packages.applicationinsights
- python38Packages.portalocker
- python39Packages.applicationinsights
- python39Packages.portalocker

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/portalocker/default.nix:1:39:
```
  |
1 | { lib, buildPythonPackage, fetchPypi, fetchpatch
  |                                       ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
