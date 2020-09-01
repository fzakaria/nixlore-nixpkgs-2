From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radicale: 3.0.3 -> 3.0.5
Date: Tue, 01 Sep 2020 00:25:46 +0000
Message-ID: <96858.r479159588@nixpkgs.nixlore.dev>
In-Reply-To: <96858@nixpkgs.nixlore.dev>
References: <96858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96858#pullrequestreview-479159588
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

breaks etesync-dav

```
builder for '/nix/store/fiz5962i7izaqmz4xly8b7d06ribpkg1-etesync-dav-0.20.0.drv' failed with exit code 1; last 10 log lines:
  adding 'etesync_dav-0.20.0.dist-info/top_level.txt'
  adding 'etesync_dav-0.20.0.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/etesync-dav-0.20.0/dist /build/etesync-dav-0.20.0
  Processing ./etesync_dav-0.20.0-py3-none-any.whl
  ERROR: Could not find a version that satisfies the requirement Radicale==3.0.3 (from etesync-dav==0.20.0) (from versions: none)
  ERROR: No matching distribution found for Radicale==3.0.3 (from etesync-dav==0.20.0)
cannot build derivation '/nix/store/kx57adwj6j3gpfnq1l02ayyh9mmc1xdz-env.drv': 1 dependencies couldn't be built
[2 built (1 failed), 9 copied (2.1 MiB), 0.4 MiB DL]
error: build of '/nix/store/kx57adwj6j3gpfnq1l02ayyh9mmc1xdz-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/96858
1 package failed to build:
etesync-dav
```
