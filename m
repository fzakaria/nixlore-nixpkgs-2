From: =?utf-8?q?Jakub_Koz=C5=82owski?= <kubukoz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] update
Date: Sat, 19 Feb 2022 23:46:53 +0000
Message-ID: <160978.patch.2ec65a88fa2d@nixpkgs.nixlore.dev>
In-Reply-To: <160978@nixpkgs.nixlore.dev>
References: <160978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160978/commits/2ec65a88fa2d2658813db120160d8be5ae2f114c
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/extension-names-full.txt       | 117 +++++++++++-------
 .../vscode/extensions/extension-names.txt     |   6 +-
 .../editors/vscode/extensions/generated.nix   |  44 +------
 .../editors/vscode/extensions/overrides.nix   |   3 +
 4 files changed, 81 insertions(+), 89 deletions(-)
 create mode 100644 pkgs/applications/editors/vscode/extensions/overrides.nix

diff --git a/pkgs/applications/editors/vscode/extensions/extension-names-full.txt b/pkgs/applications/editors/vscode/extensions/extension-names-full.txt
index 817b03a66b96..07a0147a1c24 100644
--- a/pkgs/applications/editors/vscode/extensions/extension-names-full.txt
+++ b/pkgs/applications/editors/vscode/extensions/extension-names-full.txt
@@ -1,25 +1,34 @@
-4ops.terraform
 Arjun.swagger-viewer
 WakaTime.vscode-wakatime
+1Password.op-vscode
+4ops.terraform
 a5huynh.vscode-ron
+adpyke.codesnap
 alanz.vscode-hie-server
+alefragnani.bookmarks
 alefragnani.project-manager
 alexdima.copy-relative-path
 alygin.vscode-tlaplus
-angular.ng-template
+Angular.ng-template
 antfu.icons-carbon
 antfu.slidev
-antyos.openscad
+Antyos.openscad
 apollographql.vscode-apollo
 arcticicestudio.nord-visual-studio-code
 arrterian.nix-env-selector
 asciidoctor.asciidoctor-vscode
 asvetliakov.vscode-neovim
-b4dm4n.nixpkgs-fmt
+attilabuti.brainfuck-syntax
+B4dM4n.nixpkgs-fmt
 baccata.scaladex-search
-bbenoist.nix
+badochov.ocaml-formatter
+bbenoist.Nix
 benfradet.vscode-unison
 betterthantomorrow.calva
+bierner.emojisense
+bierner.markdown-checkbox
+bierner.markdown-emoji
+bierner.markdown-mermaid
 bodil.file-browser
 bradlc.vscode-tailwindcss
 brettm12345.nixfmt-vscode
@@ -28,26 +37,28 @@ chenglou92.rescript-vscode
 christian-kohler.path-intellisense
 cmschuetz12.wal
 codezombiech.gitignore
-coenraads.bracket-pair-colorizer
-coenraads.bracket-pair-colorizer-2
+CoenraadS.bracket-pair-colorizer
+CoenraadS.bracket-pair-colorizer-2
 coolbear.systemd-unit-file
 cweijan.vscode-database-client2
-davidanson.vscode-markdownlint
+daohong-emilio.yash
+DavidAnson.vscode-markdownlint
 davidlday.languagetool-linter
 dbaeumer.vscode-eslint
 denoland.vscode-deno
 dhall.dhall-lang
 dhall.vscode-dhall-lsp-server
 disneystreaming.smithy
-divyanshuagrawal.competitive-programming-helper
+DivyanshuAgrawal.competitive-programming-helper
 donjayamanne.githistory
 dotjoshjohnson.xml
 dracula-theme.theme-dracula
 eamodio.gitlens
-editorconfig.editorconfig
+EditorConfig.EditorConfig
 edonet.vscode-command-runner
 eg2.vscode-npm-script
-elmtooling.elm-ls-vscode
+JakeBecker.elixir-ls
+Elmtooling.elm-ls-vscode
 emmanuelbeziat.vscode-great-icons
 esbenp.prettier-vscode
 ethansk.restore-terminals
@@ -60,82 +71,96 @@ formulahendry.auto-rename-tag
 formulahendry.code-runner
 foxundermoon.shell-format
 freebroccolo.reasonml
+gencer.html-slim-scss-css-class-completion
 github.copilot
 github.github-vscode-theme
 github.vscode-pull-request-github
-golang.go
-graphql.vscode-graphql
-gruntfuggly.todo-tree
+gitlab.gitlab-workflow
+golang.Go
+grapecity.gc-excelviewer
+GraphQL.vscode-graphql
+Gruntfuggly.todo-tree
 hashicorp.terraform
 haskell.haskell
-hookyqr.beautify
+HookyQR.beautify
 humao.rest-client
-ibm.output-colorizer
+IBM.output-colorizer
 iciclesoft.workspacesort
 influxdata.flux
-ionide.ionide-fsharp
-jakebecker.elixir-ls
-james-yu.latex-workshop
+Ionide.Ionide-fsharp
+irongeek.vscode-env
+JakeBecker.elixir-ls
+James-Yu.latex-workshop
 jdinhlife.gruvbox
 jkillian.custom-local-formatters
 jnoortheen.nix-ide
 jock.svg
 johnpapa.vscode-peacock
+jpoissonnier.vscode-styled-components
 justusadam.language-haskell
 kahole.magit
 kamadorueda.alejandra
 kamikillerto.vscode-colorize
+kddejong.vscode-cfn-lint
 kubukoz.nickel-syntax
 llvm-vs-code-extensions.vscode-clangd
-lokalise.i18n-ally
+Lokalise.i18n-ally
 mads-hartmann.bash-ide-vscode
-matklad.rust-analyzer
+marp-team.marp-vscode
+rust-lang.rust-analyzer
+mattn.lisp
 mechatroner.rainbow-csv
 mhutchie.git-graph
 mikestead.dotenv
 mishkinf.goto-next-previous-member
 ms-azuretools.vscode-docker
-ms-ceintl.vscode-language-pack-cs
-ms-ceintl.vscode-language-pack-de
-ms-ceintl.vscode-language-pack-es
-ms-ceintl.vscode-language-pack-fr
-ms-ceintl.vscode-language-pack-it
-ms-ceintl.vscode-language-pack-ja
-ms-ceintl.vscode-language-pack-ko
-ms-ceintl.vscode-language-pack-pt-br
-ms-ceintl.vscode-language-pack-qps-ploc
-ms-ceintl.vscode-language-pack-ru
-ms-ceintl.vscode-language-pack-tr
-ms-ceintl.vscode-language-pack-zh-hans
-ms-ceintl.vscode-language-pack-zh-hant
+MS-CEINTL.vscode-language-pack-cs
+MS-CEINTL.vscode-language-pack-de
+MS-CEINTL.vscode-language-pack-es
+MS-CEINTL.vscode-language-pack-fr
+MS-CEINTL.vscode-language-pack-it
+MS-CEINTL.vscode-language-pack-ja
+MS-CEINTL.vscode-language-pack-ko
+MS-CEINTL.vscode-language-pack-pt-BR
+MS-CEINTL.vscode-language-pack-qps-ploc
+MS-CEINTL.vscode-language-pack-ru
+MS-CEINTL.vscode-language-pack-tr
+MS-CEINTL.vscode-language-pack-zh-hans
+MS-CEINTL.vscode-language-pack-zh-hant
 ms-dotnettools.csharp
 ms-kubernetes-tools.vscode-kubernetes-tools
 ms-pyright.pyright
 ms-python.python
-ms-python.vscode-pylance
+MS-python.vscode-pylance
 ms-toolsai.jupyter
 ms-toolsai.jupyter-renderers
-ms-vscode-remote.remote-ssh
 ms-vscode.anycode
 ms-vscode.cpptools
-ms-vscode.theme-tomorrowkit
+golang.Go
+ms-vscode.Theme-TomorrowKit
+ms-vscode-remote.remote-ssh
 ms-vsliveshare.vsliveshare
 msjsdiag.debugger-for-chrome
 mskelton.one-dark-theme
 mvllow.rose-pine
 naumovs.color-highlight
+njpwerner.autodocstring
 ocamllabs.ocaml-platform
 octref.vetur
 oderwat.indent-rainbow
-pkief.material-icon-theme
-pkief.material-product-icons
+phoenixframework.phoenix
+PKief.material-icon-theme
+PKief.material-product-icons
+Prisma.prisma
 redhat.java
 redhat.vscode-yaml
+richie5um2.snake-trail
 rioj7.commandOnAllFiles
 ritwickdey.liveserver
 roman.ayu-next
 rubbersheep.gi
-rubymaniac.vscode-paste-and-indent
+Rubymaniac.vscode-paste-and-indent
+rust-lang.rust-analyzer
 ryu1kn.partial-diff
 scala-lang.scala
 scalameta.metals
@@ -143,32 +168,34 @@ serayuzgur.crates
 shardulm94.trailing-spaces
 shyykoserhiy.vscode-spotify
 silvenon.mdx
+skellock.just
 skyapps.fish-vscode
 slevesque.vscode-multiclip
 spywhere.guides
+stefanjarina.vscode-eex-snippets
 stephlin.vscode-tmux-keybinding
 stkb.rewrap
 streetsidesoftware.code-spell-checker
-styled-components.vscode-styled-components
 svelte.svelte-vscode
 svsool.markdown-memo
 tabnine.tabnine-vscode
 takayama.vscode-qq
 tamasfe.even-better-toml
+theangryepicbanana.language-pascal
 tiehuis.zig
 timonwong.shellcheck
 tobiasalthoff.atom-material-theme
 tomoki1207.pdf
 tuttieee.emacs-mcx
-tyriar.sort-lines
+Tyriar.sort-lines
 usernamehw.errorlens
 vadimcn.vscode-lldb
 valentjn.vscode-ltex
-viktorqvarfordt.vscode-pitch-black-theme
+ViktorQvarfordt.vscode-pitch-black-theme
 vincaslt.highlight-matching-tag
 vscodevim.vim
-vspacecode.vspacecode
-vspacecode.whichkey
+VSpaceCode.vspacecode
+VSpaceCode.whichkey
 wholroyd.jinja
 wix.vscode-import-cost
 xadillax.viml
diff --git a/pkgs/applications/editors/vscode/extensions/extension-names.txt b/pkgs/applications/editors/vscode/extensions/extension-names.txt
index 3b4a55386832..2864c9d4b2d5 100644
--- a/pkgs/applications/editors/vscode/extensions/extension-names.txt
+++ b/pkgs/applications/editors/vscode/extensions/extension-names.txt
@@ -1,5 +1 @@
-Arjun.swagger-viewer
-alexdima.copy-relative-path
-alygin.vscode-tlaplus
-antfu.icons-carbon
-antfu.slidev
+1Password.op-vscode
diff --git a/pkgs/applications/editors/vscode/extensions/generated.nix b/pkgs/applications/editors/vscode/extensions/generated.nix
index b884ac2ecae9..95a516ec7195 100644
--- a/pkgs/applications/editors/vscode/extensions/generated.nix
+++ b/pkgs/applications/editors/vscode/extensions/generated.nix
@@ -1,45 +1,11 @@
 { buildVscodeMarketplaceExtension, lib }:
 {
-  Arjun.swagger-viewer = buildVscodeMarketplaceExtension {
+  _1Password.op-vscode = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "Arjun";
-      name = "swagger-viewer";
-      version = "3.1.2";
-      sha256 = "1cjvc99x1q5w3i2vnbxrsl5a1dr9gb3s6s9lnwn6mq5db6iz1nlm";
-    };
-  };
-  alexdima.copy-relative-path = buildVscodeMarketplaceExtension {
-    mktplcRef = {
-      publisher = "alexdima";
-      name = "copy-relative-path";
-      version = "0.0.2";
-      sha256 = "06g601n9d6wyyiz659w60phgm011gn9jj5fy0gf5wpi2bljk3vcn";
-    };
-  };
-  alygin.vscode-tlaplus = buildVscodeMarketplaceExtension {
-    mktplcRef = {
-      publisher = "alygin";
-      name = "vscode-tlaplus";
-      version = "1.5.4";
-      sha256 = "0mf98244z6wzb0vj6qdm3idgr2sr5086x7ss2khaxlrziif395dx";
-    };
-    meta.license = [ lib.licenses.mit ];
-  };
-  antfu.icons-carbon = buildVscodeMarketplaceExtension {
-    mktplcRef = {
-      publisher = "antfu";
-      name = "icons-carbon";
-      version = "0.2.5";
-      sha256 = "12bs9i8fj11irnfk1j5jxcly91xql3nspwxf0rpfgy7fx1dyanmx";
-    };
-    meta.license = [ lib.licenses.mit ];
-  };
-  antfu.slidev = buildVscodeMarketplaceExtension {
-    mktplcRef = {
-      publisher = "antfu";
-      name = "slidev";
-      version = "0.3.3";
-      sha256 = "0pqiwcvn5c8kwqlmz4ribwwra69gbiqvz41ig4fh29hkyh078rfk";
+      publisher = "1Password";
+      name = "op-vscode";
+      version = "1.0.0";
+      sha256 = "1q4wp3gkgv6lb0kq8qqvd2bzx52w8ya790dwzs8jp3waflzr7qk5";
     };
     meta.license = [ lib.licenses.mit ];
   };
diff --git a/pkgs/applications/editors/vscode/extensions/overrides.nix b/pkgs/applications/editors/vscode/extensions/overrides.nix
new file mode 100644
index 000000000000..478c7b68b5e5
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/overrides.nix
@@ -0,0 +1,3 @@
+self: super: {
+
+}
