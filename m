From: "jkozak" <jkozak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xine-ui does not install
Date: Fri, 02 Jul 2021 07:57:30 +0000
Message-ID: <128958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128958
X-GitHub-Login: jkozak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

added `xine-ui` to `environment.systemPackages` and rebuilt, got:

```
Error in file "/nix/store/45583819lr39jpllbjdv832mvkilkpzs-system-path/share/applications/xine.desktop": "" is an invalid MIME type ("" does not contain a subtype)
```

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/lp90qhw19dcp79cnlicjg09llgh7dzsz-bash-interactive-4.4-p23-dev
copying path '/nix/store/lp90qhw19dcp79cnlicjg09llgh7dzsz-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.127, NixOS, 21.05.1252.e9148dc1c30 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(jk): `""`
 - channels(root): `"nixos-21.05.1252.e9148dc1c30"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128958
