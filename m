From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] k3s: update script fixed
Date: Sat, 26 Feb 2022 02:07:37 +0000
Message-ID: <161906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161906
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

k3s: update script fixed

Fixes #156615

## Changes

* Several fixes to update script for supporting Go Modules.

* Remove duplication of (I guess this is desirable?):
```
    "-X github.com/containerd/containerd/version.Version=${containerdVersion}"
    "-X github.com/containerd/containerd/version.Package=github.com/k3s-io/containerd"
```
  * Standardize on versions not having 'v', as Nix packages version are standardized to not have 'v'.

@euank

--

Check for logs at:
https://r.ryantm.com/log/updatescript/k3s/

---
GitHub: https://github.com/NixOS/nixpkgs/pull/161906
base-commit: 1beb6655d1d7563abe973abadc84cf28e133c42e
