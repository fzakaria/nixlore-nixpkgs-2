From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: citrix_workspace: "The option "-icaroot" is invalid"
Date: Thu, 23 Dec 2021 13:33:26 +0000
Message-ID: <151885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151885
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I launch a remote desktop session via Citrix Workspae I get the error messages:

* "The option "-icaroot" is invalid"
* "The option "/nix/store/...." is invalid

The error messages does not prevent the application from opening. So I'm unsure about the impact.

### Steps To Reproduce
Steps to reproduce the behavior:

1. Launch Citrix Workspace
2. Add a workspace
3. Launch Remote Desktop

### Expected behavior
No error message.

### Notify maintainers
@pmenke-de 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 ✘ asbachb@nixos-t14s  /tmp/tmp.99bn5797hG  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.10, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(asbachb): `"nixos-21.11pre304061.dd14e5d78e9, nixos-20.09-20.09.4393.068984c00e0"`
 - channels(root): `"nixos-22.05pre339888.81cef6b70fb, nixos-hardware, nixos-unstable-22.05pre336298.bc5d68306b4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
* citrix_workspace
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151885
