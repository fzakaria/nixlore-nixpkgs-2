From: "tsmanner" <tsmanner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rapidcheck: refactor `postInstall` to install all extras
Date: Tue, 08 Dec 2020 19:18:07 +0000
Message-ID: <106376.c740886016@nixpkgs.nixlore.dev>
In-Reply-To: <106376@nixpkgs.nixlore.dev>
References: <106376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106376#issuecomment-740886016
X-GitHub-Login: tsmanner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't done any cross platform testing of this, only confirmed that it works in WSL Debian with gcc 9.3.0.

One thing that isn't clear to me yet is whether or not the `boost` and `gmock` `cpp` files are compiled as part of the normal build, or if they'll need to get their own derivations to get them optionally included in the `rapidtest.a` that is built by default.
