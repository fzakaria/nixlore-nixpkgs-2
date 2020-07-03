From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hepmc3: 3.2.0 -> 3.2.2
Date: Fri, 03 Jul 2020 18:38:31 +0000
Message-ID: <92078.c653645853@nixpkgs.nixlore.dev>
In-Reply-To: <92078@nixpkgs.nixlore.dev>
References: <92078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92078#issuecomment-653645853
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is something you cannot expect because `nix-shell` and `mkShell` run setup hooks, it's a tool for reproducing a build environment after all. I don't think we should be optimizing for that type of use, despite it being very common.

It was also causing a build failure for `python37Packages.hepmc3` as the python38 interpreter was the one that was found.
