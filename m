From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS/NixOps docs: use general location mapping support from #174460
Date: Wed, 22 Jun 2022 13:47:44 +0000
Message-ID: <178572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178572
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


#174460 introduces a feature that lets the mapping of file locations to be done on the Nix side, rather than in the sheet.

NixOS and NixOps should use this instead of relying on the hardcoded sheet behavior, so that the sheet can be simplified.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178572
