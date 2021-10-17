From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: run checks late
Date: Sun, 17 Oct 2021 02:53:32 +0000
Message-ID: <141933.c945039721@nixpkgs.nixlore.dev>
In-Reply-To: <141933@nixpkgs.nixlore.dev>
References: <141933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141933#issuecomment-945039721
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * This will definitely break packages which have made implicit assumptions about the ordering of phases.
I successfully built all dependencies to `python39Packages.pytest-xdist` which were causing problems. (157 packages built without issue).
> 
>     * It is unintuitive IMO for installCheckPhase to happen before checkPhase
True
> 
>     * If this is python-specific, modifying global stdenv seems like too big a hammer
This is not python specifc
>
