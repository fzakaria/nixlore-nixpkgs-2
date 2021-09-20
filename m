From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Could not build aws-workspaces
Date: Mon, 20 Sep 2021 17:44:34 +0000
Message-ID: <138727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138727
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Could not build aws-workspaces.

### Steps To Reproduce
Steps to reproduce the behavior:
1. checkout 6eef746c14e77c50ba532f8d1b955c87edab79e6 (this was a HEAD commit when I tested.)
2. run `nix build .#aws-workspaces`

### Expected behavior
Successfully builds.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.
A build log https://gist.github.com/applePrincess/82740f417dbf7f88dd378b9edb9582a1
### Notify maintainers

@mausch

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.13, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210908_3c56f62`
 - channels(root): `"nixos-20.09.4393.068984c00e0, nixos-unstable-21.11pre311431.88226ea038e"`
 - channels(alice): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138727
