From: "dmedinag" <dmedinag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: terraform_0_13 providing wrong terraform version
Date: Tue, 20 Oct 2020 08:59:33 +0000
Message-ID: <101129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101129
X-GitHub-Login: dmedinag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Installing the terraform_0_13 module is providing the v0.13.3 executable instead of the v0.13.4 that is expected (from both the tag being used and the documentation of the module).

**To Reproduce**
Steps to reproduce the behavior:
1. Install terraform_0_13
2. Run `terraform --version`

**Expected behavior**
I expected the v0.13.4 version to be installed, instead of the v0.13.3

**Additional context**
I can see that the tag in [default.nix](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/networking/cluster/terraform/default.nix) seems to be the right one, but the executable we're getting out if is not right.

**Notify maintainers**
- @Chili-Man
- @babariviere
- @kalbasit
- @marsam
- @peterhoeg
- @timstott
- @zimbatm

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(dmedinag): `"home-manager, nixpkgs-21.03pre244772.502845c3e31"`
 - nixpkgs: `/Users/dmedinag/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
attribute: terraform_0_13
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101129
