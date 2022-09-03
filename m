From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebot: use FHS env
Date: Sat, 03 Sep 2022 18:49:33 +0000
Message-ID: <189546.c1236181135@nixpkgs.nixlore.dev>
In-Reply-To: <189546@nixpkgs.nixlore.dev>
References: <189546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189546#issuecomment-1236181135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> filebot --mode interactive executes /bin/stty, which is not present on
> NixOS. Fix this by running filebot in a FHS environment with coreutils.

Could we patch that or does that break the binary?
