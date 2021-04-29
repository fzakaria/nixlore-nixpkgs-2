From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.0.3 -> 21.1.1
Date: Thu, 29 Apr 2021 11:11:00 +0000
Message-ID: <119558.c829141502@nixpkgs.nixlore.dev>
In-Reply-To: <119558@nixpkgs.nixlore.dev>
References: <119558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119558#issuecomment-829141502
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did briefly re-test it with RC3 and the driver name does indeed change every time, e.g.:
- C
- (empty)
- 9`L
- /h
- k2
- ?
- o9޺
- ?we
- {
- /į

So yeah, unfortunately something's seriously broken (on a VT/tty the output is even more scary). Likely a memory corruption bug that ends up as random garbage as the driver name.
