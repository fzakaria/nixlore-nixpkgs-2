From: "Congee" <Congee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.vadimcn.vscode-lldb: 1.9.1 -> 1.9.2
Date: Fri, 09 Jun 2023 22:04:39 +0000
Message-ID: <236915.c1585177161@nixpkgs.nixlore.dev>
In-Reply-To: <236915@nixpkgs.nixlore.dev>
References: <236915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236915#issuecomment-1585177161
X-GitHub-Login: Congee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lldb version remains at 14.0.6 as I am unable to build llvm 15.0.7 from nixpkgs against the 15.x source code which seems to be exactly 15.0.0 at https://github.com/vadimcn/llvm-project/tree/codelldb/15.x

The error was
> mismatch in the patch version! we have version 15.0.7 and expected the patch version to be '7'; the source has '0' instead
