From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lib.getExe': check arguments
Date: Sat, 14 Oct 2023 00:50:10 +0000
Message-ID: <260971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260971
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
`lib.getExe'` currently does not error if incorrect arguments are passed this checks both arguments
This fixes that by check that the first argument is a derivation and the second is not a nested path

---
GitHub: https://github.com/NixOS/nixpkgs/pull/260971
base-commit: 2dc99487cabf2b485158d8b9e74b855a2ab1052a
