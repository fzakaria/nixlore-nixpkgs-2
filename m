From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchrepoproject: fix a bug
Date: Sun, 06 Aug 2023 12:19:25 +0000
Message-ID: <247501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247501
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`stripHash` changed semantics in bef6bef0d2ce2ef7cfaa3e9f1eac2cdc793560c4, this line still uses the previous one.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/247501
base-commit: 5a9f1ad3ccdd43cc6832b20697f24f03690cf06d
