From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: late-bind xdg-utils if broken
Date: Fri, 21 Jul 2023 09:05:28 +0000
Message-ID: <225115.c1645255224@nixpkgs.nixlore.dev>
In-Reply-To: <225115@nixpkgs.nixlore.dev>
References: <225115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225115#issuecomment-1645255224
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As I understand it, this will break opening URIs through xdg-open

... instead of breaking the entire build of `firefox`.  Yes.

> Is `xdg-utils` cross really unfixable?

It's a pretty awful mess of Perl that was not written with cross-compilation in mind.
