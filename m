From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pcsx2 master doesn't compile, threads deps needed
Date: Sat, 31 Oct 2020 20:56:48 +0000
Message-ID: <102275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102275
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
~~pcsx2 master now _requires_ GTK3 to even compile, which makes a `nix-build $NIXPKGS --run-env -A pcsx2` with the given cmake flags fail on the latest master.~~

**Notify maintainers**
@hrdinka 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.16-hardened, NixOS, 21.03pre249162.1dc37370c48 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.8`
 - channels(root): `"nixos-21.03pre249162.1dc37370c48"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102275
