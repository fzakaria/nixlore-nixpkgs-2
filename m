From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Synchronize cross-stdenv LLVM input with pkgs.llvmPackages
Date: Mon, 04 Jan 2021 10:19:46 +0000
Message-ID: <107594.c753889229@nixpkgs.nixlore.dev>
In-Reply-To: <107594@nixpkgs.nixlore.dev>
References: <107594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107594#issuecomment-753889229
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rewritten the PR to make the llvmPackages version explicit for some platforms in all-packages.nix, seems like the most transparent thing to do.
