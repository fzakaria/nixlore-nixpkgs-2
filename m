From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulp: fix build
Date: Sat, 30 May 2020 19:49:23 +0000
Message-ID: <89210.c636375788@nixpkgs.nixlore.dev>
In-Reply-To: <89210@nixpkgs.nixlore.dev>
References: <89210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89210#issuecomment-636375788
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure we should do this. We also do not bundle make with a C compiler. What is the common expectation here? An alternative would be to suffix $PATH to include purescript.

That is a good point. I did not look at it this way :) Also it is very easy to overcome. I just haven't thought much about it.
