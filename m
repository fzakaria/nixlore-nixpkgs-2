From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add vend support to go-modules
Date: Wed, 22 Jul 2020 22:54:51 +0000
Message-ID: <89453.c662737274@nixpkgs.nixlore.dev>
In-Reply-To: <89453@nixpkgs.nixlore.dev>
References: <89453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89453#issuecomment-662737274
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tinygo` is a more complicated package (compiler vs leaf cli tools, etc) and it has a different issue (with a different fix) than the packages covered by this PR. I wasn't expecting it to be fixed as part of this.

The two packages I did ask about are building with `runVend` now, so as I said previously I'm fine with merging this now.

`hugo` looks like it's failing with an incorrect `vendorSha256`?
