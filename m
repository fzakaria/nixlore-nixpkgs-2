From: "natto1784" <natto1784@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_CXXSTDLIB_COMPILE missing in stdenv
Date: Sun, 24 Sep 2023 08:59:35 +0000
Message-ID: <257051.c1732524580@nixpkgs.nixlore.dev>
In-Reply-To: <257051@nixpkgs.nixlore.dev>
References: <257051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257051#issuecomment-1732524580
X-GitHub-Login: natto1784
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that I see more, setup-hook.sh seems to be independently setting `NIX_CFLAGS_COMPILE`. I am not sure how we can add `libcxx` here
