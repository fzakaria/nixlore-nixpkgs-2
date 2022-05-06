From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-compute-runtime: 21.42.21270 -> 22.17.23034
Date: Fri, 06 May 2022 06:45:48 +0000
Message-ID: <171656.c1119308704@nixpkgs.nixlore.dev>
In-Reply-To: <171656@nixpkgs.nixlore.dev>
References: <171656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171656#issuecomment-1119308704
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am pointing out that `pkgs/development/compilers/spirv-llvm-translator/default.nix` has two `makeFlags` in staging, which nix does not accept :) I haven't looked into how to resolve the conflict and I am not a committer.
