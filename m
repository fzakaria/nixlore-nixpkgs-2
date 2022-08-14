From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dolibarr
Date: Sun, 14 Aug 2022 14:33:40 +0000
Message-ID: <185258.c1214390596@nixpkgs.nixlore.dev>
In-Reply-To: <185258@nixpkgs.nixlore.dev>
References: <185258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185258#issuecomment-1214390596
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took some time to read through `dolibarr` documentation and source code. As always `php` applications are notoriously difficult to "properly" package for any distribution - NixOS adds a few extra complications to that.

I believe I came up with an ideal solution for packaging this application. I pushed my code [here](https://github.com/NixOS/nixpkgs/compare/master...aanderse:nixpkgs:nixos/dolibarr?expand=1). I didn't finish the code, but I did test it a fair bit before making a few changes and pushing. A number of `TODO` items exist and have been marked. I like `caddy` for development but it is lightweight and easy to use, but I would recommend replacing `caddy` in this code with `nginx`.

If you're interested in adopting this code and putting on the finishing touches please feel free to run with it. I have no interest in this application but thought it would be a good example of how to package some `php` software like this for NixOS.

If you have any questions, comments, or need a hand to finish things up please don't hesitate to ask or ping me.
