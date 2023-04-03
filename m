From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Posit modifies packages and hence hash does not match upstream CRAN repository
Date: Mon, 03 Apr 2023 22:45:32 +0000
Message-ID: <224548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224548
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Posit modify packages they mirror by changing the DESCRIPTION file. Consequently, the hash of the tarball does not match the tarballs released by CRAN. Currently the rPackages tree has a mix of PRAN hashes and CRAN hashes, meaning some source packages will fail to be fetched.

#224451 resolves the issue by fetching packages directly from CRAN.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224548
