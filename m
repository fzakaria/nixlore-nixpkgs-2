From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/k3s: `exec: "k3s-server": cannot run executable found relative to current directory` with k3s_1_26
Date: Wed, 29 Mar 2023 15:50:05 +0000
Message-ID: <223766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223766
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```nix
{
    package = pkgs.k3s_1_26; # err
    package = pkgs.k3s_1_25; # ok
}
```
### Steps To Reproduce

### Expected behavior

### Screenshots

### Additional context
```
mar 29 11:41:13 vps systemd[1]: Starting k3s service...
mar 29 11:41:13 vps k3s[76752]: time="2023-03-29T11:41:13-04:00" level=fatal msg="exec: \"k3s-server\": cannot run executable found relative to current directory"
```
Maybe related to the k3s changes referred in https://github.com/NixOS/nixpkgs/commit/c7132173806

### Notify maintainers

@asonix maybe

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.21, NixOS, 23.05 (Stoat), 23.05pre468444.4bb072f0a8b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223766
