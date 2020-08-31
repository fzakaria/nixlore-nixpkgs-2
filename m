From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removal of Machine.nested from test-driver broke several tests (chromium, dhparams, initrd-network-ssh, taskserver, virtualbox)
Date: Mon, 31 Aug 2020 02:23:56 +0000
Message-ID: <96699.c683516855@nixpkgs.nixlore.dev>
In-Reply-To: <96699@nixpkgs.nixlore.dev>
References: <96699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96699#issuecomment-683516855
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace, @Mic92: I'd probably just make the `nested()` method run a simple `log()`, so it still allows to use context managers to structure the tests (and even one day expand on this in case we get back structured test logs).
