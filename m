From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium maintenance
Date: Sat, 11 Mar 2023 22:54:48 +0000
Message-ID: <213862.c1465044192@nixpkgs.nixlore.dev>
In-Reply-To: <213862@nixpkgs.nixlore.dev>
References: <213862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213862#issuecomment-1465044192
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Compiler bug in LLVM <= 15. Requires LLVM 16 or higher (unreleased). See also [llvm/llvm-project#48582](https://github.com/llvm/llvm-project/issues/48582).

Nice. I have started a llvm16 branch (https://github.com/nixos/nixpkgs/tree/llvm16) that's still very wipy.
I opened https://github.com/llvm/llvm-project/issues/61350 because I am not able to solve this failing test.
