From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rebar3: skip failing tests on M1 chip
Date: Tue, 13 Jul 2021 07:51:54 +0000
Message-ID: <130074.c878861952@nixpkgs.nixlore.dev>
In-Reply-To: <130074@nixpkgs.nixlore.dev>
References: <130074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130074#issuecomment-878861952
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dlesl I'm not sure which machine you are on most of the time.
A little summary of the issue is that some tests fail on an M1. 
Those tests failure appear to be related to file permissions.
I don't know much about the issue itself, I'm just tagging you in case you have more information.
I realise you might be busy, no worries at all if you can't reply.

I'm planning to merge this next monday unless there is a manifestation from someone.

@jaen just out of curiosity. Did you try to build rebar3 from source on an M1? (suggested by Thomas, it could be a way to find out if it is an M1 problem or not).
