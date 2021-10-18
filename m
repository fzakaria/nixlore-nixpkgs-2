From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Build Perl with GDBM
Date: Mon, 18 Oct 2021 16:45:39 +0000
Message-ID: <142105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142105
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This allows using the Perl-builtin module `GDBM_File`. This was previously needed in https://github.com/NixOS/nixpkgs/issues/4311, but I'm also having another use case that needs this.

###### Things done

- [x] Built Perl with this patch on _master_ successfully
- [x] Verified that the `GDBM_File.pm` file exists in the result

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142105
base-commit: b33ac6e5c077c83f3e28eaa1254442a6e28d8008
