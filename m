From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mailman module in NixOS requires postfix even though Mailman supports other MTAs
Date: Tue, 03 Nov 2020 16:40:17 +0000
Message-ID: <102641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102641
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Mailman module in NixOS requires postfix enabled and has no way to configure Mailman to work with other MTAs supported by both NixOS and mailman upstream.

**To Reproduce**
Steps to reproduce the behavior:
1. Disable postfix
2. Enable mailman
3. Fail the evaluation with an assertion

**Expected behavior**
The Mailman module allows to select an MTA of choice (or even adapts to the currently enabled MTA)

**Screenshots**
n/a

**Additional context**
[Link to Mailman docs about MTA support](https://mailman.readthedocs.io/en/latest/src/mailman/docs/mta.html#exim)

**Notify maintainers**
cc @lheckemann 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.150, NixOS, 21.03.20201011.24c9b05 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 3.0pre20200829_f156513`
 - channels(root): `""`
 - channels(vika): `""`
 - nixpkgs: `/nix/store/vjj6vlbfq661l2zllgvyspdsdyvz8hl9-source`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: ["mailman"]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102641
