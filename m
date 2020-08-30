From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removal of Machine.nested from test-driver broke several tests (chromium, dhparams, initrd-network-ssh, taskserver, virtualbox)
Date: Sun, 30 Aug 2020 22:41:18 +0000
Message-ID: <96699.c683479776@nixpkgs.nixlore.dev>
In-Reply-To: <96699@nixpkgs.nixlore.dev>
References: <96699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96699#issuecomment-683479776
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To do this as a straight revert, we also need to revert #96152 “nixos/test: colour machine names”. Submitted as #96703.
