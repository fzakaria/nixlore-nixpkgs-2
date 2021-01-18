From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Mon, 18 Jan 2021 22:47:17 +0000
Message-ID: <108562.c762501899@nixpkgs.nixlore.dev>
In-Reply-To: <108562@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#issuecomment-762501899
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a rule-of-thumb for how old a package should be before we consider dropping it?

If it is broken for a longer time, patching the build failure is non trivial and upstream has no commits for a year or two would be a pretty good indication to drop it.

> For instance, the secs2d package hasn't received a release update since 2009. There are some others like this as well.

If there is activity on the repo you can try to fetch the latest commit. If that is from 2009 or 2010 than I wouldn't feel bad removing it if it is not vital for the ecosystem.
