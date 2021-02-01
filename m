From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-levenshtein: 0.12.0 -> 0.12.1
Date: Mon, 01 Feb 2021 23:41:21 +0000
Message-ID: <111614.c771238503@nixpkgs.nixlore.dev>
In-Reply-To: <111614@nixpkgs.nixlore.dev>
References: <111614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111614#issuecomment-771238503
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The security fix is the only change according to `HISTORY.txt`.

> 0.12.1
> ------
>
> * Fixed handling of numerous possible wraparounds in calculating the size
>   of memory allocations; incorrect handling of which could cause denial
>   of service or even possible remote code execution in previous versions
>   of the library.

https://github.com/ztane/python-Levenshtein/blob/07785f1516ea099ded127bceea71b5fa41147306/HISTORY.txt#L5-L11

Also the maintainer seemingly added doctest two weeks ago, mabye we can add that to our checkPhase? https://github.com/ztane/python-Levenshtein/commit/0a7703156ec4f78403391b3e0ce39e3a87cc92dd
