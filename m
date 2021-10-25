From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: shogun fails to build on master
Date: Mon, 25 Oct 2021 03:01:40 +0000
Message-ID: <142811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142811
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
shogun fails to build since the eigen 3.4.0 bump: https://hydra.nixos.org/build/155318500

### Additional context
The package is a likely candidate for removal. Upstream is unresponsive and development has halted. 

Removed from debian: https://tracker.debian.org/news/1087653/removed-320-9-from-unstable/
Removed from fedora: https://src.fedoraproject.org/rpms/shogun/c/fad4614ae86b308901a0e670ffbeaeb9267af569?branch=rawhide
Blocking vcpkg update: https://github.com/microsoft/vcpkg/pull/19665#issuecomment-938021896 https://github.com/shogun-toolbox/shogun/issues/4870#issuecomment-936086582

### Notify maintainers
@edwtjo

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: shogun
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142811
