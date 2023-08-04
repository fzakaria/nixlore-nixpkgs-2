From: "puhsu" <puhsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fish shell installed with nix error at startup: "Runtime path not available."
Date: Fri, 04 Aug 2023 21:34:07 +0000
Message-ID: <247228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247228
X-GitHub-Login: puhsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Fish errors at startup, when installed on ubuntu via nix. With the following errors:
```sh
error: Runtime path not available.
error: Try deleting the directory /tmp/fish. and restarting fish.
```
After that it works fine.

### Steps To Reproduce
1. install nix on ubuntu (nix version 2.15.0) (18/22 reproduces on either one for me)
2. run `nix-env -iA nixpkgs.fish`
3. try starting fish with `fish`

### Expected behavior
fish startsup without error

### Additional context
This does not replicate on macos for me, fish runs and installs fine there.

### Notify maintainers

@cole-h 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-150-generic, Ubuntu, 18.04.6 LTS (Bionic Beaver), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.0`
 - nixpkgs: `/nix/store/w7k58nkr2n6r00hgx6a3rf6zhidlwmd2-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247228
