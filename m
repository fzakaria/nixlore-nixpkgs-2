From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Audiobookshelf
Date: Mon, 01 May 2023 14:00:32 +0000
Message-ID: <229297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229297
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *audiobookshelf*

### Build log
```
error: builder for '/nix/store/n76x8hnpkpab4dl3z21bkis4p4kfwbzi-tone-0.1.5.drv' failed with exit code 1;
       last 10 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/ywgpqyqzzaxysmm5sfiwp6ad06y5sh16-source
       > source root is source
       > patching sources
       > configuring
       > Executing dotnetConfigureHook
       >   Determining projects to restore...
       > /build/source/tone/tone.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Crossgen2.linux-x64 with version (= 6.0.16)
       > /build/source/tone/tone.csproj : error NU1102:   - Found 1 version(s) in nugetSource [ Nearest version: 6.0.15 ]
       >   Failed to restore /build/source/tone/tone.csproj (in 2.82 sec).
       For full logs, run 'nix log /nix/store/n76x8hnpkpab4dl3z21bkis4p4kfwbzi-tone-0.1.5.drv'.
error: 1 dependencies of derivation '/nix/store/ms3jcxzdbmjri0kynm7rhkda8ayx4a5c-audiobookshelf-2.2.18.drv' failed to build

```
### Notify maintainers
@jvanbruegge

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.11-xanmod1, NixOS, 23.05 (Stoat), 23.05.20230430.da45bf6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.0`
 - nixpkgs: `/etc/nix/flake-channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229297
