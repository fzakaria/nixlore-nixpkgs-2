From: "robinp" <robinp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashlink: init at 1.12
Date: Sat, 25 Jun 2022 16:45:35 +0000
Message-ID: <179019.c1166323374@nixpkgs.nixlore.dev>
In-Reply-To: <179019@nixpkgs.nixlore.dev>
References: <179019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179019#issuecomment-1166323374
X-GitHub-Login: robinp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI I tried this on a non-nixos machine as well - hashlink there starts at least (doesn't exit with unable to load hdll), but exits with couldn't create window. strace indicates it couldn't find some GLX libs. So there might be some setups still where this binary doesn't work as-is, but probably that's something to sort later.

(Tried to get mesa built with hashlink if that would help, but that seems non-trivial, at least not just a simple make & go)
