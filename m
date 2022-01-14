From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.rich: 10.16.2 -> 11.0.0
Date: Fri, 14 Jan 2022 00:06:31 +0000
Message-ID: <154858.c1012629268@nixpkgs.nixlore.dev>
In-Reply-To: <154858@nixpkgs.nixlore.dev>
References: <154858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154858#issuecomment-1012629268
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:
```
builder for '/nix/store/mdifm752nq49rayx2ba2dnv4s2cywbwb-python3.9-surepy-0.7.2.drv' failed with exit code 1; last 10 log lines:
  Finished creating a wheel...
  Finished executing pipBuildPhase
  installing
  Executing pipInstallPhase
  /private/tmp/nix-build-python3.9-surepy-0.7.2.drv-0/source/dist /private/tmp/nix-build-python3.9-surepy-0.7.2.drv-0/source
  Processing ./surepy-0.7.2-py3-none-any.whl
  Requirement already satisfied: requests<3.0.0,>=2.24.0 in /nix/store/9fyqqkr23q0n7hw4l2imrsjmx3dh86yz-python3.9-requests-2.26.0/lib/python3.9/site-packages (from surepy==0.7.2) (2.26.0)
  Requirement already satisfied: aiohttp[speedups]>=3.7.4 in /nix/store/bd1gvg6mihhh1zcbf77czf2yafgw150v-python3.9-aiohttp-3.8.1/lib/python3.9/site-packages (from surepy==0.7.2) (3.8.1)
  ERROR: Could not find a version that satisfies the requirement rich<11.0.0,>=10.1.0 (from surepy) (from versions: none)
  ERROR: No matching distribution found for rich<11.0.0,>=10.1.0
```
