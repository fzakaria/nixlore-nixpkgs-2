From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: davinci-resolve: > curl: (3) URL rejected: Malformed input to a URL function
Date: Fri, 07 Jul 2023 16:10:54 +0000
Message-ID: <242091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242091
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build davinci-resolve

### Build log

```
curl: (3) URL rejected: Malformed input to a URL function
```


### Notify maintainers
@jshcmpbll 

Uh, also while checking, in search.nixos.org the source link for davinci-resolve points to [here](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/build-support/build-fhsenv-bubblewrap/default.nix#L226) instead of [here](https://github.com/NixOS/nixpkgs/blob/73d174c62ba412c79358895282b6ecee9497469a/pkgs/applications/video/davinci-resolve/default.nix#L30)
### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.4-zen1, NixOS, 23.11 (Tapir), 23.11.20230627.e18dc96`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242091
