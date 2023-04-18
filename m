From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: slint vscode plugin
Date: Tue, 18 Apr 2023 09:07:56 +0000
Message-ID: <226826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226826
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

vscode plugin for slint-lsp.

The existing vcsode plugin comes with its own version of slint-lsp - a compiled binary - that will not work under nixos.

While slint-lsp already exists, the vscode plugin will not use it, it seems the may be reluctant to change this but are willing to review PRs, see <https://github.com/slint-ui/slint/issues/2577>.

But perhaps a better solution may be to package the vscode plugin in nixpkgs with a link to the version to the specific slint-lsp that is supported.

Also see https://github.com/NixOS/nixpkgs/blob/nixos-22.11/pkgs/development/tools/misc/slint-lsp/default.nix /CC:@xgroleau

**Metadata**

* homepage URL: https://slint-ui.com/
* source URL: https://github.com/slint-ui/slint/
* license: gpl3+.
* platforms: all (I think)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226826
