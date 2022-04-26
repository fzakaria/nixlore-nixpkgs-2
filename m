From: "clkamp" <clkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openocd-0.11.0 fails to build
Date: Tue, 26 Apr 2022 17:59:46 +0000
Message-ID: <170458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170458
X-GitHub-Login: clkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`openocd` fails to build. Looking at hydra when it started to fail (https://hydra.nixos.org/build/173962870) it could be due to GCC 11 update.

### Additional context

Just adding `-Wno-error=misleading-indentation` to the `NIX_CFLAGS_COMPILE` only leads to the next error.

### Notify maintainers
@bjornfor
@prusnak
@eliasnaur

### Metadata
```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.3, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170458
