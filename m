From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cozy: remove
Date: Fri, 14 Jan 2022 17:41:19 +0000
Message-ID: <154903.c1013326024@nixpkgs.nixlore.dev>
In-Reply-To: <154903@nixpkgs.nixlore.dev>
References: <154903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154903#issuecomment-1013326024
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides the expectation that `python3Packages.cozy` should be https://pypi.org/project/Cozy/ there is the problem that the current `python3Packages.cozy` is not a Python module (you're not supposed to do `import cozy`) and so should be a top-level attribute. I raised these issues in November and the maintainer didn't seem to be interested in fixing them. If nobody else steps up to do so immediately I will go ahead and merge this.
