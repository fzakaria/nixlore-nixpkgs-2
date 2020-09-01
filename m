From: "buffet" <buffet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rclone: fusermount not in PATH
Date: Tue, 01 Sep 2020 21:19:22 +0000
Message-ID: <96928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96928
X-GitHub-Login: buffet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

`rclone mount` fails as fusermount isn't in the PATH (in pure nix-shells, or when directly using `${pkgs.rclone}/bin/rclone`).

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p rclone`
2. `rclone mount remote:path /some/path`
3. You should get `failed to mount FUSE fs: fusermount: exec: "fusermount": executable file not found in $PATH`.

**Expected behavior**
A clear and concise description of what you expected to happen.

I expect rclone mount to just work the way it's supposed to.

**Notify maintainers**

@danielfullmer

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.58, NixOS, 20.03post-git (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - nixpkgs: `/nix/store/96pn32ivdpxaz8d8cq765jhllvb334xl-source`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: rclone
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96928
