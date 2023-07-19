From: "nat-418" <nat-418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NOT A NIXPKGS BUG nor the cause of any failure stdenv: `pop_var_context: head of shell_variables not a function context`
Date: Wed, 19 Jul 2023 09:34:46 +0000
Message-ID: <214822.c1641755521@nixpkgs.nixlore.dev>
In-Reply-To: <214822@nixpkgs.nixlore.dev>
References: <214822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214822#issuecomment-1641755521
X-GitHub-Login: nat-418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is there some mitigation for this I can do? Because right now I'm getting this error when trying to build various Python packages and it is pretty annoying.
> 
> Either ignore it or backport the fix [#207083 (comment)](https://github.com/NixOS/nixpkgs/pull/207083#issuecomment-1426398528)

How do I ignore it? It seems to break my builds.
