From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.tests.firefox{,-esr} fails on hydra
Date: Mon, 06 Jun 2022 11:30:20 +0000
Message-ID: <176502.c1147347630@nixpkgs.nixlore.dev>
In-Reply-To: <176502@nixpkgs.nixlore.dev>
References: <176502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176502#issuecomment-1147347630
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed, the yield does not yield anything and is only used to interrupt the function calls.
