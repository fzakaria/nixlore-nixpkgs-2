From: "Lillecarl" <Lillecarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tangram is packaged without SSL/TLS support
Date: Mon, 12 Sep 2022 07:42:55 +0000
Message-ID: <190890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190890
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Tangram doesn't support SSL/TLS. "Please install glib-networking"

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Tangram
2. Browse any TLS site

### Expected behavior
Site opens

### Screenshots
![image](https://user-images.githubusercontent.com/207073/189597975-9779931d-0ae2-49df-a163-9131abc2cff7.png)

### Additional context
This bug is so crucial to the usage of the package that it proves nobody is using it(Who browses the web w/o TLS today?). Is this a perfect example for https://discourse.nixos.org/t/should-we-consider-a-deprecation-removal-policy-for-nixpkgs/17516 ?

### Notify maintainers
@austinbutler 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.63, NixOS, 22.11 (Raccoon), 22.11.20220901.2da64a8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190890
