From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.qpsolvers: init at 3.4.0
Date: Thu, 31 Aug 2023 02:14:18 +0000
Message-ID: <244532.c1700271104@nixpkgs.nixlore.dev>
In-Reply-To: <244532@nixpkgs.nixlore.dev>
References: <244532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244532#issuecomment-1700271104
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right. I can build scs with `nix-build -A python3Packages.scs`.
Let's disable that test only for x86_64-linux.
