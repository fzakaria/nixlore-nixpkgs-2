From: "JeanHuguesdeRaigniac" <JeanHuguesdeRaigniac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell: failure on extensions-0.0.0.1 while bumping from ghc8107 to ghc902
Date: Sat, 10 Sep 2022 09:23:00 +0000
Message-ID: <190654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190654
X-GitHub-Login: JeanHuguesdeRaigniac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
```console
[user@system:~]$ direnv reload
```
### Build log
[gist](https://gist.github.com/JeanHuguesdeRaigniac/5e14bbd90de1d3a6056f9fba3e2d242f)
### Additional context

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.6.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190654
