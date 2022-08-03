From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell-language-server: make linking configureable in wrapper
Date: Wed, 03 Aug 2022 16:31:05 +0000
Message-ID: <158669.c1204198750@nixpkgs.nixlore.dev>
In-Reply-To: <158669@nixpkgs.nixlore.dev>
References: <158669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158669#issuecomment-1204198750
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I‘d be delighted to hear, if anyone is experiencing any TH+hls+linking issues.
> 
> I am on the fence if we should enable dynamic linking by default.
> 
> Still this PR is strict improvement. Thank you ver much!

Just wanted to add why I think this was a good change.

I wasted many hours if not days because dynamic linking not being on messed up TH. It negatively affected my experiment/proposal to use Nix at work.

Plus I think "it works for common cases like TH" is more common than "I don't want a 5GB closure". Haskell users, especially Haskell on Nix users are used to using 100s of gigabytes of space for better or worse.

At least... I am given I have 20-40 direnv environments across various ghc versions, some also with different hls versions.
