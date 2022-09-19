From: "Luke Gorrie" <luke@nuddy.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lispPackages_new: 2021-12-30 -> 2022-07-08
Date: Mon, 19 Sep 2022 20:13:46 +0000
Message-ID: <191961.patch.f3afc9460eac@nixpkgs.nixlore.dev>
In-Reply-To: <191961@nixpkgs.nixlore.dev>
References: <191961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191961/commits/f3afc9460eacd148007634895dfd93dc096d0ef1
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SBCL tests:

    $ (cd test;  sbcl --script test.lisp sbcl)
    Testing sbcl on 16 cores
    [85/395] ERROR cl-ppcre-test
    [105/395] ERROR cl-protobufs
    [257/395] ERROR cl-postgres_slash_tests
    [313/395] ERROR nyxt
    [316/395] ERROR s-sql_slash_tests
    [379/395] ERROR simple-date_slash_postgres-glue
    [382/395] ERROR mgl
    [389/395] ERROR xpath_slash_test
    [395/395] OK varjo
    Done (387/395).

    8 Errors:
      cl-ppcre-test: 1
      cl-protobufs: 1
      cl-postgres_slash_tests: 1
      nyxt: 1
      s-sql_slash_tests: 1
      simple-date_slash_postgres-glue: 1
      mgl: 1
      xpath_slash_test: 1

CCL tests:

    $ (cd test;  sbcl --script test.lisp ccl)
    Testing ccl on 16 cores
    [86/395] ERROR cl-ppcre-test
    [103/395] ERROR cl-protobufs
    [165/395] ERROR cl-postgres_slash_tests
    [292/395] ERROR nbd
    [315/395] ERROR nyxt
    [319/395] ERROR s-sql_slash_tests
    [337/395] ERROR mgl
    [367/395] ERROR stumpwm
    [371/395] ERROR simple-date_slash_postgres-glue
    [385/395] ERROR woo
    [386/395] ERROR xpath_slash_test
    [394/395] ERROR varjo
    [395/395] OK cxml_slash_test
    Done (383/395).

    12 Errors:
      cl-ppcre-test: 1
      cl-protobufs: 1
      cl-postgres_slash_tests: 1
      nbd: 1
      nyxt: 1
      s-sql_slash_tests: 1
      mgl: 1
      stumpwm: 1
      simple-date_slash_postgres-glue: 1
      woo: 1
      xpath_slash_test: 1
      varjo: 1
---
 .../lisp-modules-new/import/main.lisp         |     2 +-
 .../development/lisp-modules-new/imported.nix | 10743 ++++++++++------
 2 files changed, 6731 insertions(+), 4014 deletions(-)

[nixlore: this patch is 946621 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/lisp-modules-new/import/main.lisp b/pkgs/development/lisp-modules-new/import/main.lisp
diff --git a/pkgs/development/lisp-modules-new/imported.nix b/pkgs/development/lisp-modules-new/imported.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/f3afc9460eacd148007634895dfd93dc096d0ef1.patch
