From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iterm2 does not build on aarch64-darwin
Date: Wed, 17 Nov 2021 02:02:43 +0000
Message-ID: <146337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146337
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The iterm2 package (https://search.nixos.org/packages?channel=21.05&show=iterm2&from=0&size=50&sort=relevance&type=packages&query=iterm2) does not build on aarch64-darwin. I'm getting the following error message:
```
warning: iTerm2 isn't code signed but requires entitlements. It is not possible to add entitlements to a binary without signing it. (in target 'iTerm2' from project 'iTerm2')
** BUILD FAILED **
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Try installing/building `iterm2`.
2. Observe the build failure.

### Expected behavior
The package to build.

### Screenshots
n/a

### Additional context
Complete logs are available here: https://gist.github.com/samuela/4bc3732dd27e2d6007ba0dc0390bd79a.

### Notify maintainers

@tricktron

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.1.0, macOS 12.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(samuelainsworth): `"darwin, home-manager, nixpkgs-21.11pre330734.5cb226a06c4"`
 - channels(root): `"nixpkgs-21.11pre330734.5cb226a06c4"`
 - nixpkgs: `/Users/samuelainsworth/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: iterm2
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146337
