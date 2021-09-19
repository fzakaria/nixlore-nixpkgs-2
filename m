From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sourcehut/gitsrht: Creation of source tarballs fails due to missing gzip
Date: Sun, 19 Sep 2021 09:30:34 +0000
Message-ID: <138511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138511
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When downloading a source tarball from my NixOS-powered sourcehut instance, I get an empty file and the following message in gitsrht's log:
```
Sep 19 11:02:55 servant gunicorn[46430]: gzip -cn: gzip: command not found
```

### Notify maintainers
@eadwu @tomberek

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.17, NixOS, 21.11.20210605.883c097 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(root): `"nixos, home-manager"`
 - channels(malte): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138511
