From: "Thelta" <Thelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qtcreator's clang plugins does not exist in unstable channel.
Date: Tue, 20 Apr 2021 14:44:29 +0000
Message-ID: <119959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119959
X-GitHub-Login: Thelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
qtcreator from unstable channel doesn't come with clang plugins even though default value of withClangPlugins is true. This problem doesn't exist in 20.09 channel.

**To Reproduce**
Steps to reproduce the behavior:
1. Download qtcreator from unstable channel. You can look which plugins are loaded from Help -> "About Plugins".

**Expected behavior**
Clang plugins namely ClangCodeModel, ClangFormat and ClangTools should be loaded.


**Notify maintainers**
@akaWolf

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.23-1-MANJARO, Manjaro Linux, noversion`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(ati): `"nixgl, nixpkgs-21.05pre283529.8389dcb67d9, nixpkgs-2009-20.09.3866.9a1672105db, nixpkgs-unstable-21.05pre283529.8389dcb67d9"`
 - nixpkgs: `/home/ati/.nix-defexpr/channels/nixpkgs`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: qtcreator
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119959
