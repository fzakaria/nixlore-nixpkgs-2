From: "lobre" <lobre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Universal-ctags is missing Yaml support
Date: Wed, 28 Sep 2022 09:25:08 +0000
Message-ID: <193303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193303
X-GitHub-Login: lobre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The package universal-ctags does not come with Yaml support.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `ctags --list-languages | grep Yaml` returns empty.

### Expected behavior
It should return `Yaml`. For instance, when installed using `apt`, the `Yaml` support is enabled. I guess that `ctags` should be compiled with `Yaml` support for it to be enabled.

### Notify maintainers
@mimame @bobrik 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-126-generic, Ubuntu, 20.04.5 LTS (Focal Fossa), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(brevetl): `"home-manager, nixgl, nixpkgs"`
 - nixpkgs: `/home/brevetl/.nix-defexpr/channels/nixpkgs`
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193303
