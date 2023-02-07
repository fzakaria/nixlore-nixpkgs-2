From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to access clang tools in clangStdenv
Date: Tue, 07 Feb 2023 03:44:03 +0000
Message-ID: <214945.c1420155957@nixpkgs.nixlore.dev>
In-Reply-To: <214945@nixpkgs.nixlore.dev>
References: <214945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214945#issuecomment-1420155957
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`clang-tools` is a batch of wrappers of binaries in `clang-unwrapped`. Hence the steps might be:
1. Separate the tools in `clang-unwrapped` to an extra output
2. Modify `clang-tools` to use the new output
3. Fix regressions
