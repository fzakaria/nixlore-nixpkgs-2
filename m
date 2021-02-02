From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.6.3 -> 2.6.4
Date: Tue, 02 Feb 2021 10:27:03 +0000
Message-ID: <111627.c771535166@nixpkgs.nixlore.dev>
In-Reply-To: <111627@nixpkgs.nixlore.dev>
References: <111627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111627#issuecomment-771535166
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @prusnak sorry for missing that. I'll fix it. If possible, could you explain how it built successfully for me locally even with the incorrect sha value?

You "fetched" the hash via `nix-prefetch-github` above. So when you started the build, the hash was successfully resolved to the checkout tree you created earlier.
