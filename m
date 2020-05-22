From: "a-t-richard" <a-t-richard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] fix secp256k1 broken package
Date: Fri, 22 May 2020 15:27:32 +0000
Message-ID: <88612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88612
X-GitHub-Login: a-t-richard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way setup_version is checked generated errors. I fixed it via postPatch by using string comparison (don't know if it's optimal).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88612
base-commit: 76ef888a042129d33ac0ccb44c14927dafb1ebd6
