From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_{7-12}.compiler-rt: install resource files to DATADIR
Date: Sat, 15 May 2021 13:07:11 +0000
Message-ID: <123103.c841656596@nixpkgs.nixlore.dev>
In-Reply-To: <123103@nixpkgs.nixlore.dev>
References: <123103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123103#issuecomment-841656596
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd strongly suggest that we should first have some solution that doesn't involve rebuilding darwin stdenv. Otherwise it yet another few days of waiting (for chromium to work).

If we only touch `mkExtraBuildCommands*` in `llvm/*/default.nix`, that should achieve that, right?

(As a side note, seems like darwin stdenv doesn't link the resource files into the resource root at all).
