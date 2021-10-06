From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.llvm-vs-code-extensions.vscode-clangd: init at 0.1.13
Date: Wed, 06 Oct 2021 14:37:48 +0000
Message-ID: <140703.r772799592@nixpkgs.nixlore.dev>
In-Reply-To: <140703@nixpkgs.nixlore.dev>
References: <140703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140703#pullrequestreview-772799592
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with
```
nix-build -I nixpkgs=. -E 'with import <nixpkgs> {config={allowUnfree = true;};}; vscode-with-extensions.override {vscodeExtensions = with vscode-extensions; [llvm-vs-code-extensions.vscode-clangd];}'
```
Successfully loaded the extension, LGTM.

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
