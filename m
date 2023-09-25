From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: improve build phases output
Date: Mon, 25 Sep 2023 21:48:47 +0000
Message-ID: <257229.c1734511068@nixpkgs.nixlore.dev>
In-Reply-To: <257229@nixpkgs.nixlore.dev>
References: <257229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257229#issuecomment-1734511068
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way nom gets the phase information is incredibly weird because some code, and I don't remember where exactly but I think in nixpkgs and not in nix, injects a fake internal json message. I forgot exactly how it works. But maybe someone could check whether this PR breaks phase reporting in nom? (And nom might not be the only thing relying on these messages.)
