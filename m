From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The backport bot tries to backport a second time if labels are updated
Date: Wed, 14 Jun 2023 07:40:45 +0000
Message-ID: <237699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237699
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The backport bot tries to create a backport pr every time labels are updated, even when a backport already happened and/or the pr is closed.

### Steps To Reproduce

See any pull request here: https://github.com/NixOS/nixpkgs/issues?q=label%3A%2212.+first-time+contribution%22+label%3A%22backport+release-23.05%22 or https://github.com/NixOS/nixpkgs/issues?q=label%3A%2212.+first-time+contribution%22+label%3A%22backport+release-22.11%22

### Expected behavior

Redundant backports are not attempted

### Screenshots

![image](https://github.com/NixOS/nixpkgs/assets/8182846/df4bb60e-55c0-4428-9dd5-53d310e280d1)

### Additional context

https://github.com/NixOS/nixpkgs/pull/218173#issuecomment-1589952219

### Notify maintainers

@domenkozar

### Metadata

n/a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237699
