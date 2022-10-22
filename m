From: "nicobonada" <nicobonada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vivaldi doesn't open links from external applications (when commandLineArgs has newlines)
Date: Sat, 22 Oct 2022 16:05:41 +0000
Message-ID: <197243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197243
X-GitHub-Login: nicobonada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When clicking on a link (for example in Discord) vivaldi opens a new window with the starting page instead of going to the right address.

### Steps To Reproduce
Steps to reproduce the behavior:
None of the following 3 methods work:
* click on a link in Discord with vivaldi set as default
* run `xdg-open https://google.com` with vivaldi set as default
* run `vivaldi https://google.com` from a terminal

### Expected behavior
Linked website opens

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
This might be a problem with the vivaldi script included in the package as running the package's `.vivaldi-wrapped` binary directly works as expected.

### Notify maintainers

@otwieracz
@badmutex

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.2, NixOS, 22.11 (Raccoon), 22.11pre419369.301aada7a64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - channels(nico): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197243
