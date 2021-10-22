From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] pythonPackages: removes Python2 broken packages
Date: Fri, 22 Oct 2021 15:03:43 +0000
Message-ID: <141794.c949714251@nixpkgs.nixlore.dev>
In-Reply-To: <141794@nixpkgs.nixlore.dev>
References: <141794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141794#issuecomment-949714251
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think it makes sense in this case because packages were already broken and this is clean-up.

Broken since when? If in the last couple of releases they were ok, a user upgrading to 21.11 will get an error like:
```
error: undefined variable 'torchar'...
```
which doesn't say if the package was removed, renamed or the reason why it's missing. Say she then reads the release notes and finds no mention of any of this, double check for typos and finally, after wading through the PRs, figures it was deleted here. It's definitely not a good experience, so that's why it's a good reason.

> This PR is even removing some aliases

Yeah, you can guess I'm not a fan of doing this.
