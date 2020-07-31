From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.binwalk: add dependencies
Date: Fri, 31 Jul 2020 06:49:36 +0000
Message-ID: <94268.c666960759@nixpkgs.nixlore.dev>
In-Reply-To: <94268@nixpkgs.nixlore.dev>
References: <94268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94268#issuecomment-666960759
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like you should package `cramfsck` and `cramfsswap` as applications then pass them to the python wrapper so they are available.

I'm not sure if the current PR would solve the issue. IIRC, python packages which are passed through propagatedBuildInputs don't propagate their commands, just the packages.
