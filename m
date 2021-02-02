From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: goimapnotify: sh not found in $PATH when retrieving password
Date: Tue, 02 Feb 2021 23:23:36 +0000
Message-ID: <111688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111688
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When running as a systemd service [via home-manager](https://github.com/nix-community/home-manager/blob/5263fe459413a411e51355bfae5b5673b481dbe3/modules/services/imapnotify.nix), goimapnotify fails to fetch mail with:

```Feb 02 19:27:29 hostname goimapnotify[10072]: 2021/02/02 19:27:29 Can't retrieve password from command: exec: "sh": executable file not found in $PATH```

This comes from https://gitlab.com/shackra/goimapnotify/-/blob/master/command.go#L38, which might need patching.

**Notify maintainers**
@wohanley @duairc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111688
