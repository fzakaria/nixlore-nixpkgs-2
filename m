From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 0.20.0 -> 0.20.1
Date: Tue, 11 Aug 2020 15:02:47 +0000
Message-ID: <94480.c672000388@nixpkgs.nixlore.dev>
In-Reply-To: <94480@nixpkgs.nixlore.dev>
References: <94480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94480#issuecomment-672000388
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(1) I think that export command has no effect.
(2) Upon closer inspection of [genbuild.sh](https://github.com/bitcoin/bitcoin/blob/7ff64311bee570874c4f0dfa18f518552188df08/share/genbuild.sh#L27) it seems that having `git` unavailable is equivalent.

Based on (2) I'm not so sure anymore that it is worthwhile doing anything.
