From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-api-python-client: 2.6.0 -> 2.7.0
Date: Sun, 06 Jun 2021 22:20:02 +0000
Message-ID: <125998.c855471939@nixpkgs.nixlore.dev>
In-Reply-To: <125998@nixpkgs.nixlore.dev>
References: <125998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125998#issuecomment-855471939
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125998` at 6cc58c26 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  28 packages built successfully:

- beancount (python38Packages.beancount)
- deja-dup
- duplicity
- duply
- fava
- gcalcli
- git-annex-remote-googledrive
- home-assistant
- kmymoney
- ledger2beancount
- lieer
- python38Packages.beancount_docverif
- python38Packages.drivelib
- python38Packages.goobook
- python38Packages.google-api-python-client
- python38Packages.oauthenticator
- python38Packages.pydrive
- python38Packages.weboob
- python38Packages.woob
- python39Packages.beancount
- python39Packages.beancount_docverif
- python39Packages.drivelib
- python39Packages.goobook
- python39Packages.google-api-python-client
- python39Packages.oauthenticator
- python39Packages.pydrive
- python39Packages.weboob
- python39Packages.woob

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/google-api-python-client/default.nix:37:5:
```
   |
37 |     maintainers = with maintainers; [ ];
   |     ^
```
