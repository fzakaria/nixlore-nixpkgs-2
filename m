From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc on musl: Crude hack to allow integer-simple
Date: Sun, 19 Sep 2021 13:18:48 +0000
Message-ID: <138429.c922472567@nixpkgs.nixlore.dev>
In-Reply-To: <138429@nixpkgs.nixlore.dev>
References: <138429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138429#issuecomment-922472567
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have put out an alternative PR #138524, which switches `ghc8102Binary` -> `ghc8107Binary` as the bootstrap compiler instead.

If it works, that should be cleaner than this workaround.
