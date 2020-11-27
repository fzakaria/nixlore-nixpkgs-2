From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-lib: Don't use tryEval for packagePlatforms
Date: Fri, 27 Nov 2020 10:33:42 +0000
Message-ID: <105042.c734766522@nixpkgs.nixlore.dev>
In-Reply-To: <105042@nixpkgs.nixlore.dev>
References: <105042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105042#issuecomment-734766522
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I remember, back in 2009 Hydra evaluated a single Nix list of jobs on each platform, and an evaluation error while computing the list meant no jobs scheduled. The situation is of course better now.
