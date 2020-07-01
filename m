From: "taketwo" <taketwo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ripgrep: PCRE2 is not available in this build of ripgrep
Date: Wed, 01 Jul 2020 10:38:40 +0000
Message-ID: <91928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91928
X-GitHub-Login: taketwo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

PCRE2 is not available in ripgrep that is installed with `nix-env -i ripgrep`. This wasn't always the case, i.e. some time ago (not sure how long though, maybe a month) it was available.

**To Reproduce**


1. `nix-env -i repgrep`
2. `rg --pcre2 foobar`

**Expected behavior**

Search using a PCRE2 regex should happen.


**Additional context**

I see that the expression has an option for PCRE2 and it is enabled by default:

https://github.com/NixOS/nixpkgs/blob/2c33e5da9eb9feb82e2b77000e8488fdb8032fbc/pkgs/tools/text/ripgrep/default.nix#L7


**Notify maintainers**

@tailhook @globin @Ma27 @zowoq 

**Metadata**

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.0-61-generic, Ubuntu, 18.04.4 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(sergey): `"nixpkgs-20.09pre232692.7db146538e4"`
 - nixpkgs: `/home/sergey/.nix-defexpr/channels/nixpkgs`
```


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91928
