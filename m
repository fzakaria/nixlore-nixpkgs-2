From: "ylh" <ylh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinentry-mac: 0.9.4 -> 1.1.1.1
Date: Mon, 22 Aug 2022 04:07:14 +0000
Message-ID: <176203.c1221779634@nixpkgs.nixlore.dev>
In-Reply-To: <176203@nixpkgs.nixlore.dev>
References: <176203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176203#issuecomment-1221779634
X-GitHub-Login: ylh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, checking in binaries feels a little gross, but it's worth noting that `Main.xib` and `Pinentry.xib` have not changed in years, and going by the commit history, they're unlikely to change that often going forward. If by some run of bad luck they do, *and* the corresponding version is security-critical, it's always possible to mark as insecure while we scramble to generate fresh nibs.
