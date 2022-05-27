From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 22.05: nixops fails with "waiting for exclusive access to the Nix store for ca drvs "
Date: Fri, 27 May 2022 10:27:42 +0000
Message-ID: <174900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174900
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After updating a system to NixOS 22.05 beta via nixops, further update attempts (while the machine runs 22.05) lock up with:
```
machine......> waiting for exclusive access to the Nix store for ca drvs...
```
and stay there forever.

Rebooting the machine into 21.11 and redeploying works around the issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/174900
