From: "robinp" <robinp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Leveldb is not compiled with Snappy
Date: Mon, 08 Jun 2020 22:05:27 +0000
Message-ID: <89850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89850
X-GitHub-Login: robinp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having the "snappy" package as a build dep would make the Makefile pick it up and use.

In practice, most LevelDB dbs use snappy compression by default, so having leveldb built without snappy support will bloat storage and surprising.

Search juice: `db iteration error: Corruption: corrupted compressed block contents`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89850
