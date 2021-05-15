From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Termite is deprecated
Date: Sat, 15 May 2021 12:57:50 +0000
Message-ID: <122929.c841655464@nixpkgs.nixlore.dev>
In-Reply-To: <122929@nixpkgs.nixlore.dev>
References: <122929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122929#issuecomment-841655464
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package has been dead for years now and no prominent fork emerged so far. And while it is possible that the announcement might trigger something, even against its recommendations, I do not consider anything but life support forks likely.

But we actually already have [one such fork](https://github.com/NixOS/nixpkgs/pull/103704) right in Nixpkgs. As long as @JJJollyjim or someone else wants to fix the occasional incompatibilities with newer versions of VTE and no security vulnerability is found, there is not much to do.

We could keep this open in case a new upstream appears but again, that is unlikely to happen so I would just close this and do nothing until the package stops building or otherwise breaks.
