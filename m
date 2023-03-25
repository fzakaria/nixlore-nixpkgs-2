From: "Rampoina" <Rampoina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix setbfree UI
Date: Sat, 25 Mar 2023 13:46:14 +0000
Message-ID: <223070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223070
X-GitHub-Login: Rampoina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
The package was being built without UI because it was applying to the wrong file. Changing the file to be patched to common.mak fixes that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/223070
base-commit: 5bc16e8139a0c0cc6bcf93ec90033a082b52e17b
