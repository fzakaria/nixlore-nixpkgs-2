From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A list of packages that grep for "python2"
Date: Mon, 06 Dec 2021 23:33:10 +0000
Message-ID: <148779.c987364934@nixpkgs.nixlore.dev>
In-Reply-To: <148779@nixpkgs.nixlore.dev>
References: <148779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148779#issuecomment-987364934
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`py3c` is a "Python 2/3 compatibility layer for C extensions". It uses `python2` as a `checkInput`. The only way for it not to depend on `python2` would be `doCheck = false`.
