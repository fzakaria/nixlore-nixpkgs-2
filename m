From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] many python3Packages unbreak build on python 3.10
Date: Tue, 04 Jan 2022 21:41:07 +0000
Message-ID: <153432.c1005191053@nixpkgs.nixlore.dev>
In-Reply-To: <153432@nixpkgs.nixlore.dev>
References: <153432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153432#issuecomment-1005191053
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:

```
builder for '/nix/store/50rajgq8ws7qmwlyhrlfjkxdipqi96s7-python3.9-jedi-language-server-0.34.11.drv' failed with exit code 1; last 10 log lines:
  Successfully built jedi-language-server
  Removed build tracker: '/private/tmp/nix-build-python3.9-jedi-language-server-0.34.11.drv-0/pip-req-tracker-s1llakqw'
  Finished creating a wheel...
  Finished executing pipBuildPhase
  installing
  Executing pipInstallPhase
  /private/tmp/nix-build-python3.9-jedi-language-server-0.34.11.drv-0/source/dist /private/tmp/nix-build-python3.9-jedi-language-server-0.34.11.drv-0/source
  Processing ./jedi_language_server-0.34.11-py3-none-any.whl
  ERROR: Could not find a version that satisfies the requirement jedi==0.18.0 (from jedi-language-server) (from versions: none)
  ERROR: No matching distribution found for jedi==0.18.0
```
