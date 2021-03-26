From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.google-auth-httplib2: 0.0.4 -> 0.1.0
Date: Fri, 26 Mar 2021 11:25:47 +0000
Message-ID: <117676.c808137664@nixpkgs.nixlore.dev>
In-Reply-To: <117676@nixpkgs.nixlore.dev>
References: <117676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117676#issuecomment-808137664
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117676` at fc1fc531 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python39Packages.beancount_docverif <https://gist.github.com/51ff4787e5499cf523792a7044854c94>

  7 packages skipped due to time constraints:

- deja-dup
- duplicity
- duply
- kmymoney
- lieer
- python38Packages.weboob
- python39Packages.weboob

  16 packages built successfully:

- beancount (python38Packages.beancount)
- fava
- gcalcli
- ledger2beancount
- python38Packages.beancount_docverif
- python38Packages.goobook
- python38Packages.google-api-python-client
- python38Packages.google-auth-httplib2
- python38Packages.oauthenticator
- python38Packages.pydrive
- python39Packages.beancount
- python39Packages.goobook
- python39Packages.google-api-python-client
- python39Packages.google-auth-httplib2
- python39Packages.oauthenticator
- python39Packages.pydrive

  1 suggestion:

- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/google-auth-httplib2/default.nix:2:3:
```
  |
2 | , isPy3k
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 117676` at fc1fc531 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- kmymoney

  23 packages built successfully:

- beancount (python38Packages.beancount)
- deja-dup
- duplicity
- duply
- fava
- gcalcli
- ledger2beancount
- lieer
- python38Packages.beancount_docverif
- python38Packages.goobook
- python38Packages.google-api-python-client
- python38Packages.google-auth-httplib2
- python38Packages.oauthenticator
- python38Packages.pydrive
- python38Packages.weboob
- python39Packages.beancount
- python39Packages.beancount_docverif
- python39Packages.goobook
- python39Packages.google-api-python-client
- python39Packages.google-auth-httplib2
- python39Packages.oauthenticator
- python39Packages.pydrive
- python39Packages.weboob

  1 suggestion:

- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/google-auth-httplib2/default.nix:2:3:
```
  |
2 | , isPy3k
  |   ^
```
