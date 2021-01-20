From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-fonts: 2019-07-14 -> unstable-2021-01-19
Date: Wed, 20 Jan 2021 09:37:33 +0000
Message-ID: <110027.c763472149@nixpkgs.nixlore.dev>
In-Reply-To: <110027@nixpkgs.nixlore.dev>
References: <110027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110027#issuecomment-763472149
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110027` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and are new build failure:

- ricty: log was empty

1 package built:

- inconsolata
```
builder for '/nix/store/1fniq0b82853s80210c5pi8d88khbaka-ricty_generator-4.1.1.sh.drv' failed with exit code 1; last 7 log lines:                                                                                                                                                                                                                                                         trying http://www.yusa.lab.uec.ac.jp/~yusa/ricty/ricty_generator-4.1.1.sh
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
	                                   Dload  Upload   Total   Spent    Left  Speed
									       0     0    0     0    0     0      0      0 --:--:--  0:00:02 --:--:--     0
										     curl: (22) The requested URL returned error: 404 Not Found
											   error: cannot download ricty_generator-4.1.1.sh from any mirror
											   cannot build derivation '/nix/store/q5xr9i09bmaxs4445v1c74vrim8bi8a4-ricty-4.1.1.drv': 1 dependencies couldn't be built
											   cannot build derivation '/nix/store/5x20nra7hlyidbz070i9wbj1vaf7lmy1-env.drv': 1 dependencies couldn't be built
```
Unrelated.
