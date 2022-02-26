From: "ShalokShalom" <ShalokShalom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam crashing on launch
Date: Sat, 26 Feb 2022 08:29:22 +0000
Message-ID: <161944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161944
X-GitHub-Login: ShalokShalom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Steam crashes, once the initial download is done.  

### Steps To Reproduce
Steps to reproduce the behavior:
1. ... Download this package
2. ... Launch it
3. ...

### Expected behavior
Steam starts

### Screenshots
![Screenshot_20220226_091957](https://user-images.githubusercontent.com/6344099/155836001-e88aefcd-1557-4b2e-9c73-b6371aaa4cda.png)

### Additional context
CrashID=bp-d42b02dc-fd23-48ad-a7d8-9a6a02220226

### Strace

https://paste.ee/p/yfbnB

### Notify maintainers
@jagajaga
@jonringer

### Metadata
nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                     
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.23-1, KaOS, 2022`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
****

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161944
