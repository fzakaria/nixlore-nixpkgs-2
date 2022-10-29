From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.perf: fix cross-compilation by providing HOSTLD
Date: Sat, 29 Oct 2022 20:06:25 +0000
Message-ID: <197697.c1295958201@nixpkgs.nixlore.dev>
In-Reply-To: <197697@nixpkgs.nixlore.dev>
References: <197697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197697#issuecomment-1295958201
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good question. I'd say normally 1000+ packages (or a non-trivial change) is a natural candidate for `staging`. I was wondering if kernels (and their deps) specifically are faster to build and thous had a chance to get to `master` faster. I ran the `nixpkgs-review` locally and it did not finish in 2 hours,

Thus I suggest switching to `staging`.
