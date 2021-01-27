From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] cryptopp: 8.2.0 -> 8.4.0
Date: Wed, 27 Jan 2021 13:05:45 +0000
Message-ID: <110795.c768272245@nixpkgs.nixlore.dev>
In-Reply-To: <110795@nixpkgs.nixlore.dev>
References: <110795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110795#issuecomment-768272245
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just looking into the test failure of `pycryptopp`. Am somewhat hesitant to just turn off tests on interpreted languages, but I couldn't find an easy solution either.

Also this broke `cryfs`, and therefore `libsForQt5.plasmavault`.
