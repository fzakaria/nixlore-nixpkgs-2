From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yubioath-flutter cannot capture QR codes
Date: Tue, 03 Jan 2023 23:38:22 +0000
Message-ID: <208953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208953
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The yubioath-flutter application fails to read QR codes on the scree.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open yubiath-flutter
2. Click the YubiKey icon in the top-right corner of the window.
3. Select "Add account
4. Click "Scan QR Code"
5. You will get an error popup at the bottom of the window

### Expected behavior
The account fields to be populated from the information in the QR code.

### Screenshots
![image](https://user-images.githubusercontent.com/2313201/210458805-5cbb438d-5161-4546-b9d6-73ddda1af44c.png)

### Additional context
No relevant errors on stdout/stderr.

### Notify maintainers
@lukegb 

### Metadata
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.12, NixOS, 22.11 (Raccoon), 22.11.20221210.9c5e57f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(aidan): `"nixpkgs"`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/aidan/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208953
