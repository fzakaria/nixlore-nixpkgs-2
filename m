From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libint: expose tunable configuration options for integral generation
Date: Sat, 03 Dec 2022 12:26:05 +0000
Message-ID: <202658.c1336149973@nixpkgs.nixlore.dev>
In-Reply-To: <202658@nixpkgs.nixlore.dev>
References: <202658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202658#issuecomment-1336149973
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I usually would agree with you that this doesn't look too good. However, this package is a bit of an exception. I am in favor of exposing these configuration options. This is a library that is used by multiple theoretical chemistry packages and with many requiring the package configured slightly differently. I would say that providing that flexibility it is strength of nix. Other distribution have a hard time doing that.

> nixpkgs is a general purpose linux distribution. If you need really specific compile flags to that level and granularity that > cannot be generalized, I would highly recommend to start a side project that can fulfill that exact need. 

There a lot of specialized packages in nixpkgs, including a lot of scientific software packages. This probably even one of the less exotic ones. 

> It is a maintenance burden and makes the code more complex than it needs to be. Also those flags are not tested or  understood by most maintainers so the package will be less good maintained and in case of breakages likely just marked broken.

I actually agree here with @sheepforce that there is no harm done of trying this version and see how it holds up. If it turns out to not be a good solution in practice, we simply change it to something simpler. Regarding maintenance: this change is proposed a maintainer of the package. This is a well maintained packaged that will certainly not be left behind as a "marked broken" package.
