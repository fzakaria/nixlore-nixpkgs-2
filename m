From: "obfusk" <obfusk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdroidserver: 1.1.9 -> 2.0.3
Date: Thu, 22 Jul 2021 19:13:50 +0000
Message-ID: <131038.c885167377@nixpkgs.nixlore.dev>
In-Reply-To: <131038@nixpkgs.nixlore.dev>
References: <131038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131038#issuecomment-885167377
X-GitHub-Login: obfusk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Duplicate of #129931

That's what I get for having this on my TODO list for two weeks before working on it :sweat_smile: Thanks!

There are some differences between the PRs though:

* `substituteInPlace setup.py --replace ...` doesn't seem to be needed any more, so I removed it.
* I also removed the no longer needed dependencies on `docker` and `docker-py`.
* and I changed the maintainer to myself (which seems logical since I'm one of the upstream developers).

It it's all right with you, I'll make a new PR w/ those additional changes (since yours has been merged already).
