From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: 8.10.4 -> 8.10.6
Date: Sat, 03 Jul 2021 11:57:01 +0000
Message-ID: <126195.c873396478@nixpkgs.nixlore.dev>
In-Reply-To: <126195@nixpkgs.nixlore.dev>
References: <126195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126195#issuecomment-873396478
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, the big hydra run is generally not a blocker. And we don‘t need to wait for the aarch64 support.
> 
> But last time we tried ghc 8.10.5 it had some problems breaking some packages and it was said that 8.10.6 will come soon within a week or so. That’s why we decided to not push this further without a good reason.
> 
> Is there a special reason why you‘d want 8.10.5 soon?

Our project is hit by a compilation perf bug that it fixes, an interaction with Yesod forms causes one of our files to take multiple minutes to compile, only when optimizations are on on affected versions. It's not, I guess, super critical, in that we can continue avoiding upgrading to 8.10 series and don't need any of the features immediately, so I'm not meaning to rush. 

cc @gleachkr
