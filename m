From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] move linux packages out of all-packages
Date: Fri, 25 Jun 2021 17:31:30 +0000
Message-ID: <123401.c868723470@nixpkgs.nixlore.dev>
In-Reply-To: <123401@nixpkgs.nixlore.dev>
References: <123401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123401#issuecomment-868723470
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well we kind of already do this by having various attributes like "linux", "linux_lastest" instead of the user just saying what precise version of the kernel they want. Although in principle there is a tradeoff between "convenience for the user" and "complexity of the implementation", I think in this case the implementation is simple enough not to be an issue.
> 
> Still if this is controversal, I could drop the respective commit for now. I think moving the packages into their own package set is valuable on its own (and its the part that causes merge conflicts). Would that be acceptable?

We can move it to a different PR. This is currently tackling more than one aspect of linux-packages
