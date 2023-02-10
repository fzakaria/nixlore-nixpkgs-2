From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vadimcn.vscode-lldb: fix on Darwin
Date: Fri, 10 Feb 2023 22:24:23 +0000
Message-ID: <211321.c1426418149@nixpkgs.nixlore.dev>
In-Reply-To: <211321@nixpkgs.nixlore.dev>
References: <211321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211321#issuecomment-1426418149
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mstone Thanks for the helpful reply (and this PR)!! I've tested vadimcn.vscode-lldb on aarch64-darwin (with xcode installed) directly off your branch. Works well in neovim with rust-tools.vnim. I'm able to spin up debugger sessions for my rust projects.

Note: this is not exactly equivalent to `vscode-with-extensions`, but does directly invoke the `codelldb` executable in the adapters directory.

I wonder if that `llvm-org.lldb-vscode` symlink should be deleted...
