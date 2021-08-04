From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlcipher: fix cross build
Date: Wed, 04 Aug 2021 06:03:59 +0000
Message-ID: <132573.c892388146@nixpkgs.nixlore.dev>
In-Reply-To: <132573@nixpkgs.nixlore.dev>
References: <132573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132573#issuecomment-892388146
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```ShellSession
$ nix build .#pkgsCross.aarch64-multiplatform.sqlcipher 
$ nix shell .#qemu
$ qemu-aarch64 ./result/bin/sqlcipher 
SQLite version 3.34.1 2021-01-20 14:10:07 (SQLCipher 4.4.3 community)
Enter ".help" for usage hints.
Connected to a transient in-memory database.
Use ".open FILENAME" to reopen on a persistent database.
sqlite>
