From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] llvmPackages*.libllvm: drop outputs.patch for llvm-config.patch
Date: Sun, 02 Jan 2022 00:03:31 +0000
Message-ID: <152944.c1003638639@nixpkgs.nixlore.dev>
In-Reply-To: <152944@nixpkgs.nixlore.dev>
References: <152944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152944#issuecomment-1003638639
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so now `--link-shared` is broken for cross, but `--link-static` works… I'll need to investigate what's going on.
