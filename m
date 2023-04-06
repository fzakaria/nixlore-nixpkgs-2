From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meraki-cli: init at 1.5.0
Date: Thu, 06 Apr 2023 18:50:06 +0000
Message-ID: <222266.c1499480669@nixpkgs.nixlore.dev>
In-Reply-To: <222266@nixpkgs.nixlore.dev>
References: <222266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222266#issuecomment-1499480669
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The latter has working tests, but there are no tags in the repo. I'm not sure which is preferred.
> 
> Oof, no tags confused
> 
> I would give working tests slight preference personally, but this really sucks (especially for automated updates where you would have to guess which commits match to which release...)
> 
> Maybe we can just have it as an `unstable-yyyy-mm-dd` version too and just package straight from their master branch?

Is it possible to build the same package from both Pypi and GitHub?
