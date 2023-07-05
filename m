From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't set multiple targets with Btrbk
Date: Wed, 05 Jul 2023 10:34:45 +0000
Message-ID: <241662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241662
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It's important to have more than one backup, yet I can't seem to configure more than 1 backup target. I apologize if this is due to my incompetence somehow. Without luck, I have spent hours reading through Btrbk docs, NixOS Btrbk Wiki, NixOS code
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/backup/btrbk.nix

### Expected behavior
It would be good if the target value accepted a String or List `[]`, then I could unambiguously add more backup targets without nesting.

### Notify maintainers
@tu-maurice @oxalica @symphorien

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241662
