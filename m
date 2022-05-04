From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-modules: simplify overriding
Date: Wed, 04 May 2022 23:41:34 +0000
Message-ID: <171586.c1118029508@nixpkgs.nixlore.dev>
In-Reply-To: <171586@nixpkgs.nixlore.dev>
References: <171586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171586#issuecomment-1118029508
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I'm just too tired and I'm not seeing it but neither are used in `go-modules` derivation so I'm not really following.

While I realise some people want a way of being able to override this TBH I don't think is a good idea. Rather than introducing more complexity to address the non-default use case maybe we should try to find another approach that would hopefully be simpler even if it is a rewrite of `buildGoModule` (which I've been thinking about doing anyway).
