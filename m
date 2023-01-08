From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: okular: Can't find PDF files in "Open"
Date: Sun, 08 Jan 2023 15:56:39 +0000
Message-ID: <209706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209706
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In Okular, when opening a file in the "Open" menu, PDF files are not shown in the file picker, even if you filter specifically for them. They only show with the filter "All Files", or on "Open Recent".
There is no problem actually opening a PDF file.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open Okular
2. "Open..."
3. Navigate to where there should be a PDF file
4. There is no PDF file listed

### Expected behavior
PDF files are listed.

### Additional context
I tried deleting the configurations files from `.config` and `.local/share`, but no dice.
Other programs (like LibreOffice) have no problem listing PDF files.

### Notify maintainers
@ttuegel @turion 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.2-zen1, NixOS, 23.05 (Stoat), 23.05.20230103.298add3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209706
