From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv.mkDerivation: be less strict about check execution for cross
Date: Tue, 26 Apr 2022 23:26:39 +0000
Message-ID: <140271.c1110342859@nixpkgs.nixlore.dev>
In-Reply-To: <140271@nixpkgs.nixlore.dev>
References: <140271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140271#issuecomment-1110342859
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed my take on this now, let me know if you like it. When we've finalized it, I'll add an entry for the release notes. We should target 22.11, so we have enough time to figure out where we need to enable tests again and where we should be stricter with `canExecute`.

Tested `nixStatic` and `pkgsLLVM.nix` again, the latter fails, but I'd blame it on LLVM (need to look tomorrow properly).
