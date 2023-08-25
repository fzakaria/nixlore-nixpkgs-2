From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.ninja-python: replace with a stub implementation
Date: Fri, 25 Aug 2023 15:53:52 +0000
Message-ID: <246963.c1693575359@nixpkgs.nixlore.dev>
In-Reply-To: <246963@nixpkgs.nixlore.dev>
References: <246963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246963#issuecomment-1693575359
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I believe python2 is broken by this PR; it lands on master via #248496, and I can get python2 to build on [its parent](https://github.com/NixOS/nixpkgs/commit/bceafd3a3ad0494c87922993a271606acabccf3d) but afterward, not anymore. Maybe it's time to give up python2 and mark it as broken...
> 
> It builds fine on both master and staging-next.

Ah my bad, it should be `python2.7-flit-core` which is a dependency of `python-2.7.18.6-env`, I missed the `-env` part... Sorry for the misleading information... Now it seems to me that the culprit lies somewhere else; sorry for the inconvenience.
