From: "virchau13" <virchau13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pentablet: Unify packages?
Date: Wed, 27 Dec 2023 09:43:48 +0000
Message-ID: <213263.c1870129085@nixpkgs.nixlore.dev>
In-Reply-To: <213263@nixpkgs.nixlore.dev>
References: <213263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213263#issuecomment-1870129085
X-GitHub-Login: virchau13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this issue has been open for too long :P

@sochotnicky If you can make a PR with your new version (optionally with package unification), I'll test it and approve it.

Just a question:
> /var/lib files are only read as far as I can tell. They belong in /usr/share.

Are they? When I tested  the older version a year ago, modifying settings in the GUI would result in changes to the files. If that's no longer the case then it should definitely be moved under /usr/share.
