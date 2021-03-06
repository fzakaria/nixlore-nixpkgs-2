From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-cpuinfo: add sysctl to runtime dependencies
Date: Sat, 06 Mar 2021 02:04:27 +0000
Message-ID: <115220.c791839041@nixpkgs.nixlore.dev>
In-Reply-To: <115220@nixpkgs.nixlore.dev>
References: <115220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115220#issuecomment-791839041
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a conflict, so you have to do it by hand.

> > Please retarget your change to staging-next.
> 
> What's the right way to do it? I can't use `/rebase` here and if I change the target branch, Github will try to pull all of the `staging` that isn't already in `staging-next` along with my commit.

Rebase onto `staging-next` and `git push --force-with-lease`. At the same time the push happens, try to change the target branch of this pull request, so we don't unnecessarily notify too many people.
