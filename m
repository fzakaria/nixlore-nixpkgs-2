From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/editorconfig.yml: Don't use GitHub API for PR diff.
Date: Sat, 27 Nov 2021 22:23:13 +0000
Message-ID: <147625.c980800630@nixpkgs.nixlore.dev>
In-Reply-To: <147625@nixpkgs.nixlore.dev>
References: <147625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147625#issuecomment-980800630
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This caused ratelimits for large PRs (reformatting PRs)
> 
> Can you list some PRs where this happened?

https://github.com/NixOS/nixpkgs/pull/147608 see https://github.com/NixOS/nixpkgs/runs/4342305588?check_suite_focus=true though we're not sure if the ratelimit is caused by the editorconfig specifically. It seems like it does quite a few requests though.

> 
> > Test at ...
> 
> What about testing some large PRs?

Will do when github is more responsive. Need to do this on a fork as you need the updated workflow files and it's really annoying.
