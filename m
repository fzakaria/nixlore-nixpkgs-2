From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A list of packages that grep for "python2"
Date: Sun, 05 Dec 2021 21:57:29 +0000
Message-ID: <148779.c986307562@nixpkgs.nixlore.dev>
In-Reply-To: <148779@nixpkgs.nixlore.dev>
References: <148779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148779#issuecomment-986307562
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Could we target removal of all Python 2 packages instead, however keep Python 2 itself just for build purposes only? Maybe having some warn (or even an error) about usage of Python 2 in non-build contexts, for example?

Presumably, buildtime-only (and some of the runtime) Python2 uses should be fine with PyPy2 instead, which is maintained upstream and is likely to stay so?
