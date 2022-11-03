From: "Clindbergh" <Clindbergh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: citrix_workspace requires a tgz archive that is unavailable to download
Date: Thu, 03 Nov 2022 10:15:40 +0000
Message-ID: <199320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199320
X-GitHub-Login: Clindbergh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The package citrix_workspace requires the manual download of an archive on the company's website. The version required is not available to download.

### Steps to reproduce
1. Install `citrix_workspace` 
2. You will be asked to download the unavailable file (only 22.7.0.14 is available to download): 
```
In order to use Citrix Workspace, you need to comply with the Citrix EULA and download
the 64-bit binaries, .tar.gz from:

https://www.citrix.com/downloads/workspace-app/linux/workspace-app-for-linux-latest.html

(if you do not find version 22.7.0.20 there, try at
https://www.citrix.com/downloads/workspace-app/

Once you have downloaded the file, please use the following command and re-run the
installation:

nix-prefetch-url file://$PWD/linuxx64-22.7.0.20.tar.gz
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.14, NixOS, 22.05 (Quokka), 22.05.20221006.ed9b904`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Is there a workaround?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199320
