From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] certbot: add certbot.withPlugins
Date: Wed, 22 Jul 2020 09:56:58 +0000
Message-ID: <92786.c662361006@nixpkgs.nixlore.dev>
In-Reply-To: <92786@nixpkgs.nixlore.dev>
References: <92786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92786#issuecomment-662361006
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll squash the commits adding the `withPlugins` feature, but I think having individual commits of the refactor/move itself should make things more understandable.

The trailing whitespace cleanups are harder to get rid of, my editor is really persistent on cleaning these up :-D I'll see if I can move them into a individual commit, so `git blame` is happy - we should really just have a github check preventing them from occuring in first place IMHO.
