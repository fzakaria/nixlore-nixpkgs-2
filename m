From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages: fix plenary rockspec
Date: Sat, 14 Aug 2021 15:17:13 +0000
Message-ID: <133785.c898906878@nixpkgs.nixlore.dev>
In-Reply-To: <133785@nixpkgs.nixlore.dev>
References: <133785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133785#issuecomment-898906878
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@michaeladler I just meant that the git checkout in `generated-packages.nix` is `adf9d62023e2d39d9d9a2bc550feb3ed7b545d0f` currently, which is before you fixed the rockspec out-of-sync upstream. I agree that your change in conjunction with updating that git ref would work.
