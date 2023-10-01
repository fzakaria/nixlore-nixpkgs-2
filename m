From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pyside6: does not include pyside6-uic
Date: Sun, 01 Oct 2023 16:43:38 +0000
Message-ID: <258437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258437
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
pyside6 does not include any of the pyside tooling such as `pyside6-uic`. This is included in `pyside2-tools` but not for pyside6.

### Expected behavior
`pyside6-uic` is an available command and/or is provided by a new package (`pyside6-tools`)

### Additional context
I searched for this on multiple forums. Might be worth looking at this one: https://stackoverflow.com/questions/66672292/how-compile-uic-with-pyside6

### Notify maintainers

@gebner @Enzime

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.11 (Tapir), 23.11.20230925.6500b45`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/i6hq63805y784dml4j8pgkrz3lryxzld-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258437
