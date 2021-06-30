From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pytest-randomly: 3.6.0 -> 3.10.1
Date: Wed, 30 Jun 2021 19:46:34 +0000
Message-ID: <123573.c871680170@nixpkgs.nixlore.dev>
In-Reply-To: <123573@nixpkgs.nixlore.dev>
References: <123573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123573#issuecomment-871680170
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I think this is good to go. I tested all users of pytest-randomly on my branch (which is based against the merge-base of staging and master) and everything works there.

Unfortunately testing on staging isn't possible as the build fails for unrelated reasons (the reason being gfortran).

Maybe we should merge this into python-unstable as well?
