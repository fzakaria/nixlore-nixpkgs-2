From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No users.users.*.hashedPasswordFile option
Date: Sat, 26 Mar 2022 17:15:40 +0000
Message-ID: <165858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165858
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Password hashes, while less sensitive than unhashed passwords, are secrets. We should therefore have a `hashedPasswordFile` option in `users.users` that avoids both placing the hashes in the store world-readable and storing the password unhashed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165858
