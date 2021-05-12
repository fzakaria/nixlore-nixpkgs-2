From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRebar3: use `rebar3 bare compile`
Date: Wed, 12 May 2021 00:38:30 +0000
Message-ID: <122633.c839337650@nixpkgs.nixlore.dev>
In-Reply-To: <122633@nixpkgs.nixlore.dev>
References: <122633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122633#issuecomment-839337650
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more question I have is around the making of symlinks.
if rebar3 finds dependencies with $ERL_LIBS is there a need even to make the symlinks in the first place?
The initial bootstrap script is making symlinks into _build/default/lib . Is the reason so that rebar does not compile it again?
Therefore using `rebar3 bare compile` would mean that those symlinks are no longer needed?
