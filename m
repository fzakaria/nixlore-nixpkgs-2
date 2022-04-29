From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mitmproxy: checks fail while building
Date: Fri, 29 Apr 2022 12:35:22 +0000
Message-ID: <170902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170902
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

mitmproxy tests fail while building

### Steps To Reproduce
Steps to reproduce the behavior: `nix-shell -p mitmproxy`

### Expected behavior

I'm able to run `mitmproxy`

### Screenshots

https://user-images.githubusercontent.com/97820/165945159-f3628b8e-c535-4495-b943-cfa88b1cdd3a.png

### Additional context

Full build log can be found here: https://gist.github.com/bouk/cb7a8864fd6f224736f735b226b6e08a

The error in the failing tests seems to be `MemoryError: Cannot allocate write+execute memory for ffi.callback(). You might be running on a system that prevents this.`

### Notify maintainers

@fpletz @kamilchm

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.3.0, macOS 12.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.7.0`
 - channels(bouke): `"darwin, nixpkgs"`
 - channels(root): `""`
 - nixpkgs: `/Users/bouke/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170902
