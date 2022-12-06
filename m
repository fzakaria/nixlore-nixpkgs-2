From: "dearrrfish" <dearrrfish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Same `pname` for `pkgs/tools/security/age/default.nix` and `pkgs/servers/sql/postgresql/ext/age.nix`
Date: Tue, 06 Dec 2022 21:33:08 +0000
Message-ID: <204865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204865
X-GitHub-Login: dearrrfish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Same `pname` value of `age`  for following packages:
- `pkgs/tools/security/age/default.nix` (an encryption tool)
- `pkgs/servers/sql/postgresql/ext/age.nix` (a postgres extension)

### Steps To Reproduce
1. Run `nix-env -i age` will always install postgres extension

### Expected behavior
1. Either prompt to choose between options or,
2. Rename one of them

### Screenshots
N/A

### Additional context
https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+pname+%3D+%5C%22age%5C%22&type=code

### Notify maintainers
@danieldk

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.81, NixOS, 23.05 (Stoat), 23.05.20221203.61a8a98`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(mango): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204865
