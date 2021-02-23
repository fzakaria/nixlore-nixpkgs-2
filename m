From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: fix tests
Date: Tue, 23 Feb 2021 20:04:18 +0000
Message-ID: <113849.c784475165@nixpkgs.nixlore.dev>
In-Reply-To: <113849@nixpkgs.nixlore.dev>
References: <113849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113849#issuecomment-784475165
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I had seen that PR, and had actually tried manually fixing it myself in fact -- and it almost worked, except `buildRustPackage` has a bug somewhere I couldn't track down after fixing the Cargo lockfile. Either way, these breaks have been quite annoying...
