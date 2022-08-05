From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `python310Packages.tensorflow` build failure on x86_64-linux as of `8a8c18b3`
Date: Fri, 05 Aug 2022 16:14:54 +0000
Message-ID: <185273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185273
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
```console
nix-build -A python310Packages.tensorflow
```
### Build log
[gist](https://gist.github.com/mcwitt/9925990bbc4cf2e611a10dd0c22675e5)

### Additional context
First bad commit from bisection: 8a8c18b31e5f34cbdce47271571ed39e730aeb88

### Notify maintainers

@jyp @abbradar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.0-1046-oem, Ubuntu, 20.04.2 LTS (Focal Fossa), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixpkgs"`
 - channels(matt): `"home-manager, nixgl"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185273
