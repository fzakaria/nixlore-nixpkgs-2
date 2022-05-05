From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spyder broken on 21.11
Date: Thu, 05 May 2022 04:41:49 +0000
Message-ID: <171613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171613
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Spyder cannot be installed on NixOS 21.11 and master. The message is "error: python-language-server-0.36.2 not supported for interpreter python3.9", but even after working around this by using ``python38Packages`` there are many other issues.

The attached patch for 21.11 makes it work for at least Python 3.8 and 3.9. Unfortunately I do not have time to clean it up and submit the many different PRs that would be required.

[spyder_ok.zip](https://github.com/NixOS/nixpkgs/files/8628732/spyder_ok.zip)


### Steps To Reproduce
nix-shell -p spyder

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171613
