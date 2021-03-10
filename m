From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netcdf fails to build for aarch64
Date: Wed, 10 Mar 2021 16:18:44 +0000
Message-ID: <115788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115788
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`netcdf` is failing to build on hydra/master for aarch64-linux

- https://hydra.nixos.org/build/138800241
- It looks like this is a somewhat known issue: https://github.com/Unidata/netcdf-c/issues/1857
- Although the upstream bug report doesn't indicate that this should be aarch64 specific.

It looks like netcdf doesn't have a maintainer so I will take a look when I have some free time.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115788
