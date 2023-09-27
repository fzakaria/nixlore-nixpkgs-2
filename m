From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/usbguard: don't use path literal for pure evaluation
Date: Wed, 27 Sep 2023 11:51:58 +0000
Message-ID: <257621.c1737242876@nixpkgs.nixlore.dev>
In-Reply-To: <257621@nixpkgs.nixlore.dev>
References: <257621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257621#issuecomment-1737242876
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@herrwiese can you elaborate a bit on how you tested it? because the pr didn't even make it to [unstable](https://nixpk.gs/pr-tracker.html?pr=256295) yet and having the module definition of the module locally and just importing it works fine with path literals. Are you using master or nixos-small as your build input? 

I'm fine with merging this PR anyways, just a bit confused that it works fine for me as a local module (that's also probably why I missed it)
