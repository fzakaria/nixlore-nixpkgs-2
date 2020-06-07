From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] boot: fix order of arguments for `hasPrefix`
Date: Sun, 07 Jun 2020 16:30:08 +0000
Message-ID: <89751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89751
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`hasPrefix` was used with arguments flipped, so it didn't work.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89751
base-commit: a1bdb4dd8431ea1c16f569bcc6ac5994f2edff10
