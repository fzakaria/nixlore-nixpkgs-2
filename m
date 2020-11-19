From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python: Splice packages to better support cross
Date: Thu, 19 Nov 2020 08:43:16 +0000
Message-ID: <104201.r534189152@nixpkgs.nixlore.dev>
In-Reply-To: <104201@nixpkgs.nixlore.dev>
References: <104201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104201#pullrequestreview-534189152
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we don't have the current legacy, how would the interpreter + package set could look then. Like Haskell? E.g., create the package set directly, instead of via the interpreter Would that solve any issues? It should make overriding easier I think, because you no longer need to bother with `self`.

The same fix as for PyPy should be done for Graal.
