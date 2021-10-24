From: "Flakebi" <flakebi@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asciiidoctor-web-pdf: init at 1.0.0-alpha.14
Date: Sun, 24 Oct 2021 09:42:05 +0000
Message-ID: <142727.patch.aa6d2df82f34@nixpkgs.nixlore.dev>
In-Reply-To: <142727@nixpkgs.nixlore.dev>
References: <142727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142727/commits/aa6d2df82f348c1b176276d13711e3cd256fc9a1
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also add kroki and mathjax plugin.
---
 .../asciidoctor-web-pdf/default.nix           |   33 +
 .../asciidoctor-web-pdf/package.json          |   80 +
 .../asciidoctor-web-pdf/plugins/default.nix   |   47 +
 .../plugins/kroki-yarn.lock                   | 4968 +++++++++++++++
 .../plugins/kroki-yarn.nix                    | 5365 +++++++++++++++++
 .../plugins/mathjax-yarn.lock                 | 2893 +++++++++
 .../plugins/mathjax-yarn.nix                  | 3213 ++++++++++
 .../asciidoctor-web-pdf/wrapper.nix           |   13 +
 .../typesetting/asciidoctor-web-pdf/yarn.lock | 3967 ++++++++++++
 .../typesetting/asciidoctor-web-pdf/yarn.nix  | 4397 ++++++++++++++
 pkgs/top-level/all-packages.nix               |    4 +
 11 files changed, 24980 insertions(+)
 create mode 100644 pkgs/tools/typesetting/asciidoctor-web-pdf/default.nix
 create mode 100644 pkgs/tools/typesetting/asciidoctor-web-pdf/package.json
 create mode 100644 pkgs/tools/typesetting/asciidoctor-web-pdf/plugins/default.nix
 create mode 100644 pkgs/tools/typesetting/asciidoctor-web-pdf/plugins/kroki-yarn.lock
 create mode 100644 pkgs/tools/typesetting/asciidoctor-web-pdf/plugins/kroki-yarn.nix
 create mode 100644 pkgs/tools/typesetting/asciidoctor-web-pdf/plugins/mathjax-yarn.lock
 create mode 100644 pkgs/tools/typesetting/asciidoctor-web-pdf/plugins/mathjax-yarn.nix
 create mode 100644 pkgs/tools/typesetting/asciidoctor-web-pdf/wrapper.nix
 create mode 100644 pkgs/tools/typesetting/asciidoctor-web-pdf/yarn.lock
 create mode 100644 pkgs/tools/typesetting/asciidoctor-web-pdf/yarn.nix

[nixlore: this patch is 1058539 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/typesetting/asciidoctor-web-pdf/default.nix b/pkgs/tools/typesetting/asciidoctor-web-pdf/default.nix
diff --git a/pkgs/tools/typesetting/asciidoctor-web-pdf/package.json b/pkgs/tools/typesetting/asciidoctor-web-pdf/package.json
diff --git a/pkgs/tools/typesetting/asciidoctor-web-pdf/plugins/default.nix b/pkgs/tools/typesetting/asciidoctor-web-pdf/plugins/default.nix
diff --git a/pkgs/tools/typesetting/asciidoctor-web-pdf/plugins/kroki-yarn.lock b/pkgs/tools/typesetting/asciidoctor-web-pdf/plugins/kroki-yarn.lock
diff --git a/pkgs/tools/typesetting/asciidoctor-web-pdf/plugins/kroki-yarn.nix b/pkgs/tools/typesetting/asciidoctor-web-pdf/plugins/kroki-yarn.nix
diff --git a/pkgs/tools/typesetting/asciidoctor-web-pdf/plugins/mathjax-yarn.lock b/pkgs/tools/typesetting/asciidoctor-web-pdf/plugins/mathjax-yarn.lock
diff --git a/pkgs/tools/typesetting/asciidoctor-web-pdf/plugins/mathjax-yarn.nix b/pkgs/tools/typesetting/asciidoctor-web-pdf/plugins/mathjax-yarn.nix
diff --git a/pkgs/tools/typesetting/asciidoctor-web-pdf/wrapper.nix b/pkgs/tools/typesetting/asciidoctor-web-pdf/wrapper.nix
diff --git a/pkgs/tools/typesetting/asciidoctor-web-pdf/yarn.lock b/pkgs/tools/typesetting/asciidoctor-web-pdf/yarn.lock
diff --git a/pkgs/tools/typesetting/asciidoctor-web-pdf/yarn.nix b/pkgs/tools/typesetting/asciidoctor-web-pdf/yarn.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/aa6d2df82f348c1b176276d13711e3cd256fc9a1.patch
