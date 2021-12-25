From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `jemalloc` build fails on aarch64-darwin
Date: Sat, 25 Dec 2021 03:52:10 +0000
Message-ID: <152056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152056
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`python3Packages.tensorflow` does not build aarch64-darwin as of eac07edbd20ed4908b98790ba299250b5527ecdf.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Check out eac07edbd20ed4908b98790ba299250b5527ecdf.
2. `nix-build -A python3Packages.tensorflow` on aarch64-darwin

### Expected behavior
The build to succeed or the package to be marked as broken.

### Screenshots
n/a

### Additional context
Full build log: https://gist.github.com/samuela/42e5da41bb7a2e32842bd3de3777fced

### Notify maintainers

@jyp @abbradar @ndl @veprbl @danieldk @timokau

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.2.0, macOS 12.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(samuelainsworth): `"darwin, home-manager, nixpkgs-21.11pre330734.5cb226a06c4"`
 - channels(root): `"nixpkgs-21.11pre330734.5cb226a06c4"`
 - nixpkgs: `/Users/samuelainsworth/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152056
