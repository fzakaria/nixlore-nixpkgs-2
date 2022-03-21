From: "mathewprokos" <mathewprokos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fwup failes to build on aarch64-darwin
Date: Mon, 21 Mar 2022 20:29:41 +0000
Message-ID: <165167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165167
X-GitHub-Login: mathewprokos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
fwup fails to build on aarch64-darwin because mtools fails to build on aarch64-darwin which is a dependency. However mtools is only required for testing fwup and check is disabled on darwin.

### Steps To Reproduce
On a mac with aarch64 run
nix-shell -p fwup

### Expected behavior
package builds


### Notify maintainers
@georgewhewell 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 20.6.0, macOS 11.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.6.0`
 - channels(mathew.prokos): `""`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165167
