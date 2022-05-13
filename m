From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: veriT does not build on darwin
Date: Fri, 13 May 2022 21:20:17 +0000
Message-ID: <172929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172929
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `veriT` package fails to build on `aarch64-darwin`. Log: http://ix.io/3XHc

```
$ nix log /nix/store/p38hp0qgjw59zlzq5k88y5rrz3vlcv5m-veriT-2021.06.2.drv | ix
http://ix.io/3XHc
```
### Steps To Reproduce
`nix build .#veriT` on commit 7daec9cdd73b45b31a1012df321b9122de5ae42f

### Expected behavior
It should build.

### Notify maintainers
@gebner

### Metadata
```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.4.0, macOS 12.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.9.0pre20220422_7f814d6`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172929
