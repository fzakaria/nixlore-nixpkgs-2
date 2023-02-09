From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vadimcn.vscode-lldb: fix on Darwin
Date: Thu, 09 Feb 2023 22:27:17 +0000
Message-ID: <211321.c1424920881@nixpkgs.nixlore.dev>
In-Reply-To: <211321@nixpkgs.nixlore.dev>
References: <211321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211321#issuecomment-1424920881
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mstone I didn't do any rebasing, just ran:
```bash
nix run "github:mstone/nixpkgs/darwin-fix-vscode-lldb#legacyPackages.aarch64-darwin.vscode-extensions.llvm-org.lldb-vscode"
```
