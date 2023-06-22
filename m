From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kde colors only apply to kde/qt apps
Date: Thu, 22 Jun 2023 23:09:35 +0000
Message-ID: <239260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239260
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
I use red as my color. The themes work perfectly on qt based apps, a non kde example is yuzu since it uses qt.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Be on kde and select a custom color in settings -> appearance -> colors (please comment a way to do it through nixos if possible)
2. download a non-qt based app like firefox or lutris
3. theme is that app's default.

### Expected behavior
non-qt apps should apply native themes and colors like other distros do.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.34, NixOS, 23.05 (Stoat), 23.05.1194.b6c73c5fe53`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05"`
 - channels(redhawk): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239260
