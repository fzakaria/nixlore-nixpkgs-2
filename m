From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc: enable stripping for cross-compilers
Date: Mon, 25 Jul 2022 07:56:13 +0000
Message-ID: <182513.c1193712235@nixpkgs.nixlore.dev>
In-Reply-To: <182513@nixpkgs.nixlore.dev>
References: <182513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182513#issuecomment-1193712235
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to do a few more things:
- [x] drop *Host special variables and reused existing unsuffixed for host, make *Target variables empty by default.
- [x] extend the change to all `gcc` versions. That way the change would be less confusing for `gcc_debug` attribute and would benefit (or break) all targets instantly.
