From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python310Packages.pylsp-mypy: build fails
Date: Mon, 28 Nov 2022 14:27:54 +0000
Message-ID: <203459.c1329207517@nixpkgs.nixlore.dev>
In-Reply-To: <203459@nixpkgs.nixlore.dev>
References: <203459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203459#issuecomment-1329207517
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that it is caused by this recent change in `pylsp-mypy`:
https://github.com/python-lsp/pylsp-mypy/commit/99cf687798464f810b128881dbbec82aa5353e04
