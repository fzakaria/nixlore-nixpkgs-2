From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.pytest-rerunfailures doesn't build due to failed tests
Date: Thu, 04 Jun 2020 23:26:56 +0000
Message-ID: <89508.c639169060@nixpkgs.nixlore.dev>
In-Reply-To: <89508@nixpkgs.nixlore.dev>
References: <89508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89508#issuecomment-639169060
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As pytest-rerunfailures 9.0 added support from PyTest 5.4, but NixPkgs is still on pytest-rerunfailures 8.0, the bump of PyTest to 5.4 might have cause this issue.

Indeed, this problem seems to have been introduced by adb485b as part of PR #87361.

> Though why wasn't it caught by `nixpkgs-review` and/or `ofborg`?

Looks like `nixpkgs-review` wasn't used there, which I can understand with regards to the huge size of that PR. Dunno whether `ofborg` would have been an option.
