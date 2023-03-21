From: "olebedev" <olebedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: findimagedupes
Date: Tue, 21 Mar 2023 03:09:40 +0000
Message-ID: <222284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222284
X-GitHub-Login: olebedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. install `findimagedupes`:
    ```
    $ nix profile install nixpkgs#findimagedupes
    ```
2. run  it with help option:
    ```
    $ findimagedupes --help
    [...]
    ```
    For some reasons it tries build some stuff after the main package has been built and installed into the profile, I don't understand this behaviour. 

### Build log

https://gist.github.com/olebedev/bed511344d2fa8b0d1f2f8b0677aaf2e

### Notify maintainers

@Stunkymonkey 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.3.0, macOS 13.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222284
