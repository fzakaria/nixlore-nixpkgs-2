From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-lfs: configure repository and install git-lfs purely
Date: Fri, 23 Apr 2021 18:33:54 +0000
Message-ID: <120270.c825845242@nixpkgs.nixlore.dev>
In-Reply-To: <120270@nixpkgs.nixlore.dev>
References: <120270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120270#issuecomment-825845242
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there's a home-manager module which install this correctly for you in your ~/.gitconfig. Not sure if we should be augmenting the base application in this fashion.

In this context, we use git-lfs at work and the repository set up git-lfs within a shell hook. In some situations, some developers find themselves dealing with errors loading the shell and then git refuses to even change a branch, let alone pull from origin. I could install git-lfs globally, but it's difficult to get those updated without manual intervention.
