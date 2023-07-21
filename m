From: "Ninja3047" <Ninja3047@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lldb 16.0.6 broken
Date: Fri, 21 Jul 2023 03:18:04 +0000
Message-ID: <244609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244609
X-GitHub-Login: Ninja3047
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
lldb 16.0.6 does not run

### Steps To Reproduce
Steps to reproduce the behavior:
```console
$ nix run nixpkgs#lldb_16 
/nix/store/l2iidv87qb7gfdafd5s3fg3hc1h869qp-lldb-16.0.6/bin/lldb: error while loading shared libraries: libclang-cpp.so.16: cannot open shared object file: No such file or directory
```

### Expected behavior
It should run.

### Additional context
I believe it worked with earlier versions of lldb 16. It works with lldb_15.

### Notify maintainers

@dtzWill
@ericson2314
@rrbutani
@raitobezarius

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.3, NixOS, 23.11 (Tapir), 23.11.20230720.5df4d78`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/3z2ddp392iwz4dm4f040p55gylzcxyfg-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244609
