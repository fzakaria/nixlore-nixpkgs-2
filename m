From: "bertof" <bertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xp-pen-deco-01-v2-driver: 3.3.9 -> 3.2.4
Date: Sun, 14 May 2023 22:45:53 +0000
Message-ID: <230892.c1547018260@nixpkgs.nixlore.dev>
In-Reply-To: <230892@nixpkgs.nixlore.dev>
References: <230892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230892#issuecomment-1547018260
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, `makeBinaryWrapper` [does not support the `--run` ](https://github.com/NixOS/nixpkgs/blob/7b0ef8534280b50751f33b5cfd560dd0e76438eb/pkgs/build-support/setup-hooks/make-binary-wrapper/make-binary-wrapper.sh#LL87C1-L87C13)argument, so I would still need a `makeWrapper` to run the checks before the main program execution.
