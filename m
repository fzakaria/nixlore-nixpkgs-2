From: "inyourfoss" <inyourfoss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: davinci-resolve
Date: Mon, 17 Jul 2023 21:07:07 +0000
Message-ID: <244049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244049
X-GitHub-Login: inyourfoss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Try to build (temporarily to try it out) *davinci-resolve* with `export NIXPKGS_ALLOW_UNFREE=1 && nix-shell -p davinci-resolve`

### Build log
Executed ` nix-store -l /nix/store/n8pclg9cn96010qb0wcq16yc83s5fsy3-davinci-resolve-src.zip.drv` and got:
```
curl: (3) URL rejected: Malformed input to a URL function
```
### Notify maintainers
@jshcmpbll
@yuuyins

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.9-200.fsync.fc38.x86_64, Nobara Linux, 38 (Thirty Eight), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244049
