From: "theduke" <theduke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: k3s: package k3s-killall.sh script
Date: Wed, 16 Sep 2020 10:10:20 +0000
Message-ID: <98090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98090
X-GitHub-Login: theduke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`k3s` provides a a `k3s-killall.sh` script that is required for orderly shutdown. (remove iptables rules, stop running containers, ...). Also `k3s-uninstall.sh` which cleans up all related directories.

Those is currently not included in the `k3s` package.

While not very complicated scripts, it would be nice to have them. (And track upstream changes)


**Notify maintainers**

@euank

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98090
