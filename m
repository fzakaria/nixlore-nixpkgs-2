From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nginx` test failing
Date: Tue, 19 Oct 2021 08:10:58 +0000
Message-ID: <142184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142184
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

A failure in NixOS test `nginx`.

https://github.com/NixOS/nixpkgs/pull/140792/checks?check_run_id=3936367258

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build -A nixosTests.nginx`

### Notify maintainers

@thoughtpolice @7c6f434c @fpletz @globin @ajs124 


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - nixosTests.nginx
# a list of nixos modules affected by the problem
module:

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142184
