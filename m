From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRebar3: use `rebar3 bare compile`
Date: Sat, 15 May 2021 11:44:35 +0000
Message-ID: <122633.c841645117@nixpkgs.nixlore.dev>
In-Reply-To: <122633@nixpkgs.nixlore.dev>
References: <122633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122633#issuecomment-841645117
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada I agree, I think it's ready to merge, but I would be interested to hear how things went with @gleber's private rebar3 project first. I did a bit more testing by just going through the top packages on hex.pm, and adding those that looked interesting (in an admittedly non-scientific way) to https://github.com/dlesl/build-rebar3-hex-test and was able to compile them all with this (and that didn't work with the `buildRebar3` on nixpkgs master)
