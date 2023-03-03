From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE Wallet in Plasma Graphical ISO obstructs wireless setup
Date: Fri, 03 Mar 2023 12:13:24 +0000
Message-ID: <219346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219346
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Connecting to wifi requires KDE Wallet setup.

I can close the window or click 'Cancel', but that means that no wifi connection will be established.

I can select 'Classic, blowfish encrypted file' and click 'Finish', but then I am prompted with a password.
The empty password works, i.e. click 'OK' and confirm to finally establish wifi connection.

I can probably also set up GPG instead, but that is not the point here.

The GNOME installer does not have this type of problem.  A single WPA passphrase prompt and you are connected.

### Steps To Reproduce
Steps to reproduce the behavior:
1. boot https://releases.nixos.org/nixos/unstable/nixos-23.05pre459463.a08d6979dd7/nixos-plasma5-23.05pre459463.a08d6979dd7-aarch64-linux.iso
3. connect to protected wifi, enter passphrase
4. get prompted by 'KDE Wallet Service'


### Expected behavior
No password manager/wallet service/whatsoever on ephemeral live/installation systems.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219346
