From: "jakobneufeld" <jakobneufeld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wxpython fails to build
Date: Thu, 02 Dec 2021 16:50:50 +0000
Message-ID: <148300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148300
X-GitHub-Login: jakobneufeld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
When I use mach-nix to package a python app, wxWidgets fails to build.
### Steps To Reproduce
Steps to reproduce the behavior:
1. package a python app with mach-nix.
2. nix-build default.nix

### Expected behavior
A clear and concise description of what you expected to happen.
wxWidgets works
### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148300
