From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djgpp: init at 12.2.0
Date: Tue, 13 Jun 2023 11:31:06 +0000
Message-ID: <237151.c1589116511@nixpkgs.nixlore.dev>
In-Reply-To: <237151@nixpkgs.nixlore.dev>
References: <237151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237151#issuecomment-1589116511
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this expression should be reworked a bit.

As I read, you are picking many different pieces of software, and they can be changed more or less independently after a new release of DJGPP.

My suggestion is to extract that extra sources acquisition to a separate file, `sources.nix`. This way, all that `*_VERSION` pollution can be factored.
