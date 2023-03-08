From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volta: init at 1.1.1
Date: Wed, 08 Mar 2023 02:08:58 +0000
Message-ID: <217233.c1459157623@nixpkgs.nixlore.dev>
In-Reply-To: <217233@nixpkgs.nixlore.dev>
References: <217233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217233#issuecomment-1459157623
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the behavior of volta when the `VOLTA_HOME` environment variable is unset?  Or more generally, after installing this package, what are the steps someone would have to do to use it?  Even if a wrapper set `VOLTA_HOME` to a mutable directory which volta then put its shims into, how would people add those shims to their `PATH`?

Maybe those questions don't need to be answered before this package is included, though. 😄
