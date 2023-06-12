From: "ChrisOboe" <ChrisOboe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: govulncheck-db
Date: Mon, 12 Jun 2023 11:34:59 +0000
Message-ID: <237338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237338
X-GitHub-Login: ChrisOboe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

The database used by govulncheck. https://go.dev/security/vuln/database

**Reason**

govulncheck by default downloads the db during runtime. This behaviour makes it impossible to run govulncheck as part of a flake check (since flake checks are network sandboxed). It would be great if the db would be packed in nixpkgs so one could use the -db flag of govulncheck to pass the path to a local db (that could be used inside a flake check).
Since this is more or less static data (but should be kept as up-to-date as possible), it would be best if this wasn't manually updated from time to time but automated by some bot or github action or whatever.

@jk @SuperSandro2000 since you are the maintainers of govulncheck

**Metadata**

* homepage URL: https://vuln.go.dev/
* source URL: https://vuln.go.dev/index/*.json
* license: ?
* platforms: all

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237338
