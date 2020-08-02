From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox stutters when not set as default browser
Date: Sun, 02 Aug 2020 12:46:26 +0000
Message-ID: <94502.c667669876@nixpkgs.nixlore.dev>
In-Reply-To: <94502@nixpkgs.nixlore.dev>
References: <94502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94502#issuecomment-667669876
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should mention nixos-unstable-small is not a good choice for user of a graphical environment. This is because the tests that run in order for that channel to advance are much fewer, and while this makes it advance faster (and nixos-unstable can be frequently blocked), this means tests like the gnome3 tests could fail and the environment could be broken. Just thought I should mention this.
