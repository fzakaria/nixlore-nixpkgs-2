From: "daudi" <daudi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: URL to install pdfstudio2022 has changed and installation now fails
Date: Mon, 24 Oct 2022 17:25:32 +0000
Message-ID: <197595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197595
X-GitHub-Login: daudi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When installing pdfstudio2022 the installation is looking for:

https://download.qoppa.com/pdfstudio/v2022/PDFStudio_v2022_0_2_linux64_adoptium17.deb

But this file doesn't exist. The current version of pdfstudio 2022 is 1.1 and I have tried changing the version number, but

https://download.qoppa.com/pdfstudio/v2022/PDFStudio_v2022_1_1_linux64_adoptium17.deb

doesn't exist either.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add pdfstudio2022 (unstable) to home.nix or configuration.nix 

### Expected behavior
Expected to download the deb file and install it.

### Screenshots
No screenshots applicable.

### Additional context
N/A

### Notify maintainers
@PhilippWoelfel 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.74, NixOS, 22.05 (Quokka), 22.05.20221019.c5203ab`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```console
  [user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.74, NixOS, 22.05 (Quokka), 22.05.20221019.c5203ab`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197595
