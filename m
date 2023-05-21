From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bambu-studio: init at 01.06.02.04
Date: Sun, 21 May 2023 22:36:19 +0000
Message-ID: <206495.c1556312788@nixpkgs.nixlore.dev>
In-Reply-To: <206495@nixpkgs.nixlore.dev>
References: <206495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206495#issuecomment-1556312788
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With #232521 merged, now the package can no longer be evaluated by default on top of master because the closed-source network plugin depends on OpenSSL 1.1 :disappointed: I'm thinking about opening an issue, but I guess it'll take time on their end.

@balacij There is likely a mismatch between the nixpkgs version your system is built on and the nixpkgs version in this PR. In the meantime, I'll probably create a flake with an overlay in a separate repo so this can be easily used.
