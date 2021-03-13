From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.httplib2: Fix tests on darwin
Date: Sat, 13 Mar 2021 17:44:01 +0000
Message-ID: <116162.c798686533@nixpkgs.nixlore.dev>
In-Reply-To: <116162@nixpkgs.nixlore.dev>
References: <116162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116162#issuecomment-798686533
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
> If you have any questions or problems please reach out to SuperSandro2000 on IRC.
> 
> Result of `nixpkgs-review pr 116162` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 
> 1 package failed to build and already failed to build on hydra master:
> * python38Packages.httplib2: [plain log](https://termbin.com/kzm8)  |  [pretty log ](https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/e7290a1ee7a8729219f0da49d1feb440/raw/index.html)
> 
> Also I am not sure if we directly want to target master with this.

I haven't been able to reproduce the issue with`test_timeout_subsequent`. I guess it's a flaky test or something like that.
