From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot see the documentation in Evince
Date: Fri, 10 Sep 2021 12:30:17 +0000
Message-ID: <137269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137269
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When evince is installed (via nix-env for example, or in systemPackages) trying to open the Help is a no-op

### Additional context
Found this when working on https://github.com/NixOS/nixpkgs/issues/60361

### Notify maintainers

@hedning @jtojnar @maxeaubrey @dasj19 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.60, NixOS, 21.05.2734.74d017edb67 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.2734.74d017edb67"`
 - channels(zarel): `"nixpkgs-21.11pre306804.bd807ed5dec"`
 - nixpkgs: `/home/zarel/.nix-defexpr/channels/nixpkgs`

```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137269
