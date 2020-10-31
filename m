From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Convert remaining python2 applications over to python3
Date: Sat, 31 Oct 2020 22:45:53 +0000
Message-ID: <101964.c719997951@nixpkgs.nixlore.dev>
In-Reply-To: <101964@nixpkgs.nixlore.dev>
References: <101964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101964#issuecomment-719997951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are still maintained `python2` forks (including commercially supported, for example [ActiveState/cpython](https://github.com/ActiveState/cpython)), it is possible to cherry-pick CVE fixes from there (if anyone concerted in security of tools which run only in buildtime sandbox)

I wouldn't do that. At some point Python 2 should just be thrown out and if software is not updated until that date it should be marked as insecure, broken or removed.
