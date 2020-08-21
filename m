From: "syberant" <syberant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pipes.sh misses runtime dependency on coreutils and ncurses
Date: Fri, 21 Aug 2020 12:10:36 +0000
Message-ID: <95902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95902
X-GitHub-Login: syberant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
pipes.sh doesn't pull in its dependencies (though most people will have them in their PATH and not notice).

Note: I have a PR coming up to fix this.

**To Reproduce**
Steps to reproduce the behavior:
1. Install pipes.sh (`nix-env -i pipes`)
2. Run `PATH="" pipes.sh`
3. It fails

**Expected behavior**
I expect pipes.sh to add its dependencies to its path (with makeWrapper).

**Notify maintainers**

@matthiasbeyer (though it's been a long time)

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.54, NixOS, 20.09pre-git (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.03.1926.f45ccd9d20b"`
 - channels(sybrand): `""`
 - nixpkgs: `/nix/store/arflmijkm4rmkdfk6m1sf9512lhnx63a-source`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pipes
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95902
