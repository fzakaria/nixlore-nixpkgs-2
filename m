From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prefetch-npm-deps: use isahc instead of ureq
Date: Thu, 29 Jun 2023 10:39:33 +0000
Message-ID: <240419.c1612847120@nixpkgs.nixlore.dev>
In-Reply-To: <240419@nixpkgs.nixlore.dev>
References: <240419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240419#issuecomment-1612847120
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @stasjok, could you test if this fixes your issue with fetching npm deps behind a proxy?

It seems not working via proxy at all. For now I don't build anything. Just running `nix run github:NixOS/nixpkgs/5ebcf21ddc77b2174abcd7c28f750a14692ee2b4#prefetch-npm-deps -- package-lock.json`. It doesn't use proxy at all. I've got a bunch of errors like:

Edit:

My bad. I picked the wrong commit (usually the top commit is last, but here I need the bottom one).
