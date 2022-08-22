From: "gurjeet" <gurjeet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postgresql_xx: Minor version upgrades
Date: Mon, 22 Aug 2022 09:47:47 +0000
Message-ID: <187845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187845
X-GitHub-Login: gurjeet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrade all supported versions of Postgres to their latest minor
versions.

10.21 -> 10.22
https://www.postgresql.org/docs/release/10.22/

11.16 -> 11.17
https://www.postgresql.org/docs/release/11.17/

12.11 -> 12.12
https://www.postgresql.org/docs/release/12.12/

13.7 -> 13.8
https://www.postgresql.org/docs/release/13.8/

14.4 -> 14.5
https://www.postgresql.org/docs/release/14.5/

The checksums used here were calculated from the sha256 checksums of
each minor version published in correspoinding .tar.bz2.sha256 files on
the official FTP site [1], using the following command:

    echo "<sha256 in hexadecimal>" | xxd -r -p | base64

[1]: https://www.postgresql.org/ftp/source/

/cc @thoughtpolice @danbst @globin @marsam @ivan

---
GitHub: https://github.com/NixOS/nixpkgs/pull/187845
base-commit: 4cd8b7633a30cf4db616beede18844278d021a65
