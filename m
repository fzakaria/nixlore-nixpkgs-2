From: "f2k1de" <f2k1de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enabling Elasticsearch (non OSS) on 22.11 fails
Date: Mon, 28 Nov 2022 15:51:11 +0000
Message-ID: <203467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203467
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


### Steps To Reproduce
Steps to reproduce the behavior:
services.elasticsearch.enable = true;

### Build log

https://gist.github.com/f2k1de/73ca3ac9a74424589ad423eef1eef41f

### Additional context
If services.elasticsearch.package is set to pkgs.elasticsearch-oss it works.

### Notify maintainers

@apeschar @basvandijk
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.79, NixOS, 22.11 (Raccoon), 22.11.20221126.899e7ca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(leah): `""`
 - channels(root): `"home-manager-21.11, nixos-21.11.335331.8a70a6808c8"`
 - nixpkgs: `/etc/src/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/203467
