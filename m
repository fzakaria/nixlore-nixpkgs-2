From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: installer.luksroot test failing on master (sometimes)
Date: Fri, 29 Jan 2021 23:08:32 +0000
Message-ID: <111223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111223
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
[nixos.tests.installer.luksroot.x86_64-linux](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.installer.luksroot.x86_64-linux) seems to be failing consistently on master now by timing out.

I wasn’t able to figure out where this problem was introduced, since it fails locally for me in the same way even on commits where Hydra has marked it successful.

**To Reproduce**
`nix build -Lf . nixosTests.installer.luksroot`

**Notify maintainers**
@vcunat?

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.92, NixOS, 21.03.git.b6b3d57856c (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.03pre265961.891f607d530"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [nixosTests.installer.luksroot]
# a list of nixos modules affected by the problem
module: []
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111223
