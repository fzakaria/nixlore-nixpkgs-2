From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fishPlugins.grc error regarding cat
Date: Sun, 01 Jan 2023 09:55:02 +0000
Message-ID: <208597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208597
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Installing `grc` and `fishPlugins.grc` on Nixos 22.11 yields `cat: /nix/store/rhnplhpv0y8kbaybaypdgvgqqh8pbdld-fishplugin-grc-unstable-2022-05-24/share/fish/vendor_conf.d/executables: No such file or directory` when building. This error also appears everytime the fish shell is started and makes it hardly usable.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install `grc` and `fishPlugins.grc` on Nixos 22.11 with `fish` as your shell
2. see the error message during build and when starting the fish shell afterwards

### Expected behavior
The Plugin working without further configuration.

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

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208597
