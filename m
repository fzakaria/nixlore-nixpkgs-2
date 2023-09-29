From: "cornedor" <cornedor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Beam modules throw `bus error` in aarch64-darwin on macOS 14 Sonoma
Date: Fri, 29 Sep 2023 20:28:50 +0000
Message-ID: <258100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258100
X-GitHub-Login: cornedor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

This is related to https://github.com/NixOS/nixpkgs/issues/257880

Aside from older Erlang version, beam modules are also not working. I currently cannot find a workaround for this issue.

### Steps To Reproduce
Steps to reproduce the behavior:
On a darwin-aarch64 system run:
 - nix-shell -p erlfmt.out --run erlfmt
 - nix-shell -p erlang-ls.out --run erlang_ls

### Expected behavior
The program runs

### Screenshots
N/A

### Additional context
Add any other context about the problem here.

### Notify maintainers

@ankhers @Br1ght0ne @happysalada @minijackson @yurrriq

### Metadata
```console
❯ nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.01 MiB download, 0.11 MiB unpacked):
  /nix/store/82w7k2rr446hjhi29kd8ckbpgbiykpiw-DarwinTools-1
  /nix/store/pj9fq9np0333iihkbkkx7qys2qjnw5gf-nix-info
copying path '/nix/store/82w7k2rr446hjhi29kd8ckbpgbiykpiw-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/pj9fq9np0333iihkbkkx7qys2qjnw5gf-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.0.0, macOS 14.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258100
