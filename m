From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Revert LightDM shell being set to bash when pantheon g-s-d is updated
Date: Sat, 24 Oct 2020 16:01:38 +0000
Message-ID: <101568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101568
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Introduced in https://github.com/NixOS/nixpkgs/pull/101563.
Pantheon's g-s-d uses a older version that used pkexec instead of the systemd interface. I believe if updated to that version this will no longer be needed. Once that's done we should revert that in the same PR

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101568
