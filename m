From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixops_unstable has insecure dependency
Date: Thu, 02 Feb 2023 18:15:14 +0000
Message-ID: <214229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214229
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ poetry audit -C pkgs/applications/networking/cluster/nixops
# poetry audit report
Loading...
Scanning 37 packages...

  • future  installed 0.18.2  affected <=0.18.2  CVE CVE-2022-40899

1 vulnerabilities found in 1 packages
```
cc @roberth @lukebfox @adisbladis @noneucat @lovesegfault

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214229
