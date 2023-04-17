From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-utils: allow lldb to be used as vscode extension again
Date: Mon, 17 Apr 2023 09:54:39 +0000
Message-ID: <218709.c1511041756@nixpkgs.nixlore.dev>
In-Reply-To: <218709@nixpkgs.nixlore.dev>
References: <218709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218709#issuecomment-1511041756
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has not been fixed
```
# ~/src/nixpkgs on  master                                                        at 11:53:49 ↕️  2 ❄️ 
; nix build --impure --expr 'with import ./.{};vscode-with-extensions.override{vscodeExtensions=[vscode-extensions.llvm-org.lldb-vscode];}'
error: attribute 'vscodeExtUniqueId' missing

       at /home/me/src/nixpkgs/pkgs/applications/editors/vscode/extensions/vscode-utils.nix:106:12:

          105|     identifier = {
          106|       id = ext.vscodeExtUniqueId;
             |            ^
          107|       uuid = "";
(use '--show-trace' to show detailed location information)
```
