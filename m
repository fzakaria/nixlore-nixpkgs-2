From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: fix sha256 on linux
Date: Thu, 16 Sep 2021 21:21:11 +0000
Message-ID: <138161.c921255021@nixpkgs.nixlore.dev>
In-Reply-To: <138161@nixpkgs.nixlore.dev>
References: <138161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138161#issuecomment-921255021
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, we should check with the upstream VSCodium team to see if they updated the release tarball. I don't know how this could have happened otherwise.

nixpkgs-upkeep runs nix-prefetch-url to get these hashes, so the only other possibility I could see is that there was some sort of network issue and nix-prefetch-url got an incomplete/corrupted download.
