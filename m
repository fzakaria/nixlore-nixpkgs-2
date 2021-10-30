From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux hardened 5.14
Date: Sat, 30 Oct 2021 10:46:05 +0000
Message-ID: <143826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143826
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I was reading through the kernels in the following:
https://github.com/NixOS/nixpkgs/blob/7e66e35e1f44c7e027d0bd8a6cd7b44b22422d08/pkgs/top-level/linux-kernels.nix

```

  packageAliases = {
    linux_default = packages.linux_5_10;
    # Update this when adding the newest kernel major version!
    linux_latest = packages.linux_5_14;
    linux_mptcp = packages.linux_mptcp_95;
    linux_rt_default = packages.linux_rt_5_4;
    linux_rt_latest = packages.linux_rt_5_11;
    linux_hardkernel_latest = packages.hardkernel_4_14;
  };
```

On line 517, linux_hardkernel_latest is defined as version 4.14. Is this a typo or do we have hardened 5.14 alias elsewhere?
Looking for linux_latest_hardened >= 5.14.

thnx,
evrim.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143826
