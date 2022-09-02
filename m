From: "9glenda" <9glenda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nuclear error on launch
Date: Fri, 02 Sep 2022 10:36:08 +0000
Message-ID: <189436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189436
X-GitHub-Login: 9glenda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When openin g nuclear I get an error and no window will open.
After opening it in wayland (sucessful) I dont get an error anymore in Xorg but no output and no opening window
### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-shell -p nuclea
2. nuclear

### Expected behavior
I expected nuclear to open. Dowloading the appimage from the nuclear website works fine.

### Screenshots
my error
```
[nix-shell:~]$ nuclear
      main › Something failed during app bootstrap
      main › TypeError: Cannot read property 'indexOf' of undefined
    at Function.t.getFileName (/nix/store/hfm6y8h0bv31jm3yqfs4prndgp6yc950-nuclear-v0.6.6-extracted/resources/app.asar/dist/main.js:2256:115456)
    at t (/nix/store/hfm6y8h0bv31jm3yqfs4prndgp6yc950-nuclear-v0.6.6-extracted/resources/app.asar/dist/main.js:2256:114606)
    at Object../node_modules/abstract-socket/lib/abstract_socket.js (/nix/store/hfm6y8h0bv31jm3yqfs4prndgp6yc950-nuclear-v0.6.6-extracted/resources/app.asar/dist/main.js:2250:281268)
    at r (/nix/store/hfm6y8h0bv31jm3yqfs4prndgp6yc950-nuclear-v0.6.6-extracted/resources/app.asar/dist/main.js:1:118)
    at /nix/store/hfm6y8h0bv31jm3yqfs4prndgp6yc950-nuclear-v0.6.6-extracted/resources/app.asar/dist/main.js:2310:16707
    at e.exports (/nix/store/hfm6y8h0bv31jm3yqfs4prndgp6yc950-nuclear-v0.6.6-extracted/resources/app.asar/dist/main.js:2310:17300)
    at c (/nix/store/hfm6y8h0bv31jm3yqfs4prndgp6yc950-nuclear-v0.6.6-extracted/resources/app.asar/dist/main.js:2310:5923)
    at Object.e.exports.sessionBus (/nix/store/hfm6y8h0bv31jm3yqfs4prndgp6yc950-nuclear-v0.6.6-extracted/resources/app.asar/dist/main.js:2310:6125)
    at er.p.init (/nix/store/hfm6y8h0bv31jm3yqfs4prndgp6yc950-nuclear-v0.6.6-extracted/resources/app.asar/dist/main.js:2717:44369)
    at new p (/nix/store/hfm6y8h0bv31jm3yqfs4prndgp6yc950-nuclear-v0.6.6-extracted/resources/app.asar/dist/main.js:2717:44188)
    at new er (/nix/store/hfm6y8h0bv31jm3yqfs4prndgp6yc950-nuclear-v0.6.6-extracted/resources/app.asar/dist/main.js:2849:415211)
    at Object.t.resolveInstance (/nix/store/hfm6y8h0bv31jm3yqfs4prndgp6yc950-nuclear-v0.6.6-extracted/resources/app.asar/dist/main.js:2679:35651)
    at /nix/store/hfm6y8h0bv31jm3yqfs4prndgp6yc950-nuclear-v0.6.6-extracted/resources/app.asar/dist/main.js:2679:37852
    at Array.map (<anonymous>)
    at Object.t.resolveInstance (/nix/store/hfm6y8h0bv31jm3yqfs4prndgp6yc950-nuclear-v0.6.6-extracted/resources/app.asar/dist/main.js:2679:35421)
    at /nix/store/hfm6y8h0bv31jm3yqfs4prndgp6yc950-nuclear-v0.6.6-extracted/resources/app.asar/dist/main.js:2679:37852
```
### Additional context
Add any other context about the problem here.

### Notify maintainers
@Ivar

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.19, NixOS, 22.11 (Raccoon), 22.11.20220828.a63021a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(glenda): `"home-manager-22.05.tar.gz, nixpkgs"`
 - nixpkgs: `/home/glenda/.nix-defexpr/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189436
