From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 0.20.0 -> 0.20.1
Date: Mon, 10 Aug 2020 21:15:33 +0000
Message-ID: <94480.c671593694@nixpkgs.nixlore.dev>
In-Reply-To: <94480@nixpkgs.nixlore.dev>
References: <94480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94480#issuecomment-671593694
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to my reading of http://www.erisian.com.au/meetbot/bitcoin-core-dev/2020/bitcoin-core-dev.2020-05-14-19.00.log.html we are *probably* fine, but it would be much safer to engage that environment variable. (h/t to yoghurt for finding me those meeting notes).

I would strongly encourage you to add `BITCOIN_GENBUILD_NO_GIT=1` to the build environment at least for this version of bitcoin.
