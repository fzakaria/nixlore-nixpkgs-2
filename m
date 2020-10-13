From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dwm: add option package
Date: Tue, 13 Oct 2020 08:49:25 +0000
Message-ID: <94185.c707593572@nixpkgs.nixlore.dev>
In-Reply-To: <94185@nixpkgs.nixlore.dev>
References: <94185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94185#issuecomment-707593572
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't this is pretty uncontroversial change? Many expressions define a `package` option and for `dwm`, it is arguably more needed than for any other program. Using an overlay feels like a hack, I would even say it breaks convention at this point: https://search.nixos.org/options?query=windowManager%20.package&from=0&size=30&sort=relevance&channel=unstable.
