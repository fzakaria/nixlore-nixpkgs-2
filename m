From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitlint: Broken Package
Date: Fri, 02 Jul 2021 14:21:20 +0000
Message-ID: <128998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128998
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Gitlint fails to build due to a dependency on click v7.1.2

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p gitlint`

**Expected behavior**
Successful build of gitlint

**Screenshots**
![image](https://user-images.githubusercontent.com/17628961/124287911-8f9f0f80-db1e-11eb-86b7-e145011eca58.png)

**Additional context**
Looks like click got separated into two packages, one where it updated to 8.0.1 and is present in `python3Packages` and one where it was kept back for `python2Packages`.

**Notify maintainers**
@ethancedwards8 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.16.3-microsoft-standard-WSL2, Ubuntu, 20.04.2 LTS (Focal Fossa)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(david): `"home-manager, nixpkgs-21.11pre299378.db6e089456c"`
 - nixpkgs: `/home/david/.nix-defexpr/channels/nixpkgs`
 - 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: gitlint
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128998
