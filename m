From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/undervolt: both `cfg.package` and `pkgs.undervolt` are used
Date: Tue, 25 Jan 2022 08:06:35 +0000
Message-ID: <156668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156668
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Both cfg.package and pkgs.undervolt are used in this module. Is it intended or a mistake?

Also, does this module need a `cfg.package`? `pkg.undervolt` seems to be the only package suitable for this module. 

### Notify maintainers

@Atemu @pbogdan @Vodurden 

### Metadata
```console
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.84, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.0pre20211206_d1aaa7e`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156668
