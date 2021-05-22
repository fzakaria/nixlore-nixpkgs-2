From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ungoogle-chromium's sandbox fails to build
Date: Sat, 22 May 2021 08:42:05 +0000
Message-ID: <123995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123995
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

For `ungoogled-chromium` attribute, the build fails: https://hydra.nixos.org/build/143434434 . The log is here: https://nix-cache.s3.amazonaws.com/log/c3i89xjqcr2a6570lhw6lbywnsn1zvw1-chromium-unwrapped-90.0.4430.212.drv



**To Reproduce**

`nix-build -A ungoogled-chromium` on [current](https://github.com/NixOS/nixpkgs/commit/d42cd445dde587e9a993cd9434cb43da07c4c5de) `nixos-unstable` branch.

**Expected behavior**

Build doesn't fail.

**Additional context**

Regular chromium doesn't fail to build

**Notify maintainers**

@primeos @squalus 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
attribute: ungoogled-chromium
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123995
