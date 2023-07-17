From: "e-minguez" <e-minguez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.10-maxminddb-2.4.0
Date: Mon, 17 Jul 2023 16:04:47 +0000
Message-ID: <243998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243998
X-GitHub-Login: e-minguez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Try to install ansible on OSX 13.4 (via fleek)

### Build log

https://gist.github.com/e-minguez/b8ad1a50d67fc07ce6cf52d250fd1bc3

### Additional context

I'm not using nix vanilla but fleek

### Notify maintainers

@fabaff

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.5.0, macOS 13.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/store/b63zicy7mkwlp4vmca056kawsrmxfr36-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243998
