From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xssstate: init at 20220924
Date: Fri, 21 Jul 2023 23:53:53 +0000
Message-ID: <244592.c1646343623@nixpkgs.nixlore.dev>
In-Reply-To: <244592@nixpkgs.nixlore.dev>
References: <244592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244592#issuecomment-1646343623
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Perhaps the short hash of the latest commit as the package version would be preferable to its date, since multiple commits can happen on the same day? If so, how is the `nixpkgs` approach to such versioning?
> 
> https://nixos.org/manual/nixpkgs/stable/#sec-package-naming:
> 
> > If a package is not a release but a commit from a repository, then the version attribute must be the date of that (fetched) commit. The date must be in "unstable-YYYY-MM-DD" format.

I see. I'll add the `unstable` prefix to `version`.
