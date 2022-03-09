From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.stdenv.cc.cc: put static libs in $lib
Date: Wed, 09 Mar 2022 21:18:30 +0000
Message-ID: <163489.c1063380358@nixpkgs.nixlore.dev>
In-Reply-To: <163489@nixpkgs.nixlore.dev>
References: <163489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163489#issuecomment-1063380358
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 hmm, I'm not sure I like the semantics of the output changing.  Normally, the lib output is for libraries that dependents will link against, but this would change it (in the static case) to being stuff needed to use the compiler, i.e. the exact same case as the default output.  It would never make sense to use one output without the other.
