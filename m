From: "laikq" <laikq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veusz: init at 3.3.1
Date: Fri, 11 Dec 2020 19:14:54 +0000
Message-ID: <93897.c743374510@nixpkgs.nixlore.dev>
In-Reply-To: <93897@nixpkgs.nixlore.dev>
References: <93897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93897#issuecomment-743374510
X-GitHub-Login: laikq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated veusz to 3.3.1 and removed astropy as a dependency, as it currently fails to build (it's also an optional dependency, so veusz will still work without astropy). I couldn't run `nixpkgs-review` this time (not enough memory on my machine), but `nix-build` worked fine for me.
