From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.astring: 0.8.3 -> 0.8.4
Date: Wed, 29 Jul 2020 11:40:25 +0000
Message-ID: <94150.c665614517@nixpkgs.nixlore.dev>
In-Reply-To: <94150@nixpkgs.nixlore.dev>
References: <94150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94150#issuecomment-665614517
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl not sure how we should go about updating `astring`, I had a quick look and some packages that depend on it are available on lower OCaml versions than 4.05, for example:

* `irmin` 1.4
* `domain-name`
* `functoria`
* `ocp-ocamlres`

might be others which have no mimimum bound set.

Not sure if it is safe to break those for OCaml < 4.05 or we should hold up on updating?
