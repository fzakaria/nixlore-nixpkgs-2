From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: 24.0.3 -> 24.0.4
Date: Fri, 23 Jul 2021 20:27:22 +0000
Message-ID: <131175.c885896747@nixpkgs.nixlore.dev>
In-Reply-To: <131175@nixpkgs.nixlore.dev>
References: <131175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131175#issuecomment-885896747
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada From a quick look at those logs it seems like the `erlang-ls` failure is similar to the one you had last time. Maybe we should set `doCheck = false;` for that derivation on darwin?
The rebar3 error looks like the one @jaen fixed in erlang/rebar3#2597.
I'm running `nixpkgs-review` on my mac atm, but I think this is fine to merge
