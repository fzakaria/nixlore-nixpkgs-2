From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: 0.33.0 -> 0.34.0
Date: Fri, 30 Sep 2022 20:24:16 +0000
Message-ID: <193341.c1263990093@nixpkgs.nixlore.dev>
In-Reply-To: <193341@nixpkgs.nixlore.dev>
References: <193341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193341#issuecomment-1263990093
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry that you're facing this error. `fzf`does work fine on the commit from this pr (c411ab6084d9c301a2ba92774d2d10046f802234). I can reproduce the error on `master`. A quick bisection indicates that 8ba120420fbdd9bd35b3a5366fa0206d8c99ade3 is the first bad commit.
