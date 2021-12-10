From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ananicy-Cpp workaround doesn't need to be enabled
Date: Fri, 10 Dec 2021 13:31:29 +0000
Message-ID: <150060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150060
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At line 87, `cgroup_realtime_workaround` is enabled. However, this workaround is only needed for `cgroup2`, not `cgroup1`.
Therefore, it is recommended to disable it, or to have it conditionally enabled according to `enableUnifiedCgroupHierarchy` value.

https://github.com/NixOS/nixpkgs/blob/4e61e1242c091246e008ff104e82f0901a37b9ca/nixos/modules/services/misc/ananicy.nix#L87-L96

PS: I am `ananicy-cpp` upstream maintainer.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150060
