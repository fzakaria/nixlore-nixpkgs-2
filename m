From: "shirakaba" <shirakaba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_PATH not set after upgrade to 21.11 / 2.4 (single-user installation on ArchLinux)
Date: Wed, 15 Dec 2021 16:07:49 +0000
Message-ID: <149791.c994935997@nixpkgs.nixlore.dev>
In-Reply-To: <149791@nixpkgs.nixlore.dev>
References: <149791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149791#issuecomment-994935997
X-GitHub-Login: shirakaba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll note that I found `NIX_PATH` was not set following a first-time multi-user installation on macOS, either (full details in comment): https://github.com/nix-community/home-manager/issues/2564#issuecomment-994771724

I subsequently found that manually filling in `NIX_PATH` in my shell as recommended by @Gerschtli above didn't seem to fix things, and actually broke `nix-shell` (full details in comment): https://github.com/nix-community/home-manager/issues/2564#issuecomment-994892592
