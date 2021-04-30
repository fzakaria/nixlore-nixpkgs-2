From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchCargoTarball: Normalize the fetched files to make hashes more stable?
Date: Fri, 30 Apr 2021 11:16:42 +0000
Message-ID: <121259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121259
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/119640#discussion_r615214401. This seems to have been caused by a Cargo change (https://github.com/NixOS/nixpkgs/pull/119640#discussion_r615220203) that caused some file permissions to change and as a result the hash of the tarball differs. One option to avoid such issues in the future would be to normalize the tarball (e.g. like `fetchzip` which extracts a tarball and produces therefore more stable hashes than `fetchurl`).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121259
