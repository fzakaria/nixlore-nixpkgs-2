From: "panda2134" <panda2134@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] netlify-cli: 6.13.2 -> 12.2.4, esbuild_netlify: 0.13.6 -> 0.14.39
Date: Tue, 22 Nov 2022 04:13:39 +0000
Message-ID: <201937.c1323022320@nixpkgs.nixlore.dev>
In-Reply-To: <201937@nixpkgs.nixlore.dev>
References: <201937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201937#issuecomment-1323022320
X-GitHub-Login: panda2134
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > how can I mention bumping two packages in the title?
> 
> It doesn't have to be in the title of the pull request, just in the commits. I'm not actually sure whether ofborg can pick up multiple attributes from a single commit message, but you have four commits, so that helps.
> 
> You could split up [bump: esbuild_netlify to 0.14.39 and netlify-cli to 12.2.4](https://github.com/NixOS/nixpkgs/pull/201937/commits/fe6b478ea30725d0faf25169872b28b0b2e88c99) into two commits, but `bump` is the wrong package ;)
> 
> Maybe you're already familiar with the rebase command. Otherwise, I can recommend jonringer's video https://www.youtube.com/watch?v=OR8Q-4PLalc
> 
> Please read the examples in https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes and use the imperative mood in the commit messages.

Thanks a lot for your help. I've renamed the commits accordingly to reflect changes in the two packages.
