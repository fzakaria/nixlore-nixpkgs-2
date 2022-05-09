From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 22.05
Date: Mon, 09 May 2022 12:12:58 +0000
Message-ID: <172160.c1121020039@nixpkgs.nixlore.dev>
In-Reply-To: <172160@nixpkgs.nixlore.dev>
References: <172160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172160#issuecomment-1121020039
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Some packages I maintain](https://zh.fail/failed/by-maintainer/GuillaumeDesforges.html) have on Hydra the errors

> OSError: Too many open files

But they build ok on nixpkgs master locally.

Example: [https://hydra.nixos.org/build/175654425/nixlog/1/tail](https://hydra.nixos.org/build/175654425/nixlog/1/tail)

Not sure of what I can do on my end.
