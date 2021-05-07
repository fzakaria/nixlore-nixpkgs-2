From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 21.05
Date: Fri, 07 May 2021 17:26:40 +0000
Message-ID: <122042.c834638978@nixpkgs.nixlore.dev>
In-Reply-To: <122042@nixpkgs.nixlore.dev>
References: <122042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122042#issuecomment-834638978
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was useful in the previous ZHFs, so I'm going to repeat it here too:
To build all packages which have you as maintainer, run `nix-build maintainers/scripts/build.nix --argstr maintainer fgaz` (adjust the maintainer name to yourself)
