From: "eitau" <eitau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [xmrig] `*** buffer overflow detected ***: terminated` on recent NixOS
Date: Fri, 04 Aug 2023 08:32:33 +0000
Message-ID: <245534.c1665222907@nixpkgs.nixlore.dev>
In-Reply-To: <245534@nixpkgs.nixlore.dev>
References: <245534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245534#issuecomment-1665222907
X-GitHub-Login: eitau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started getting `*** buffer overflow detected ***: terminated` errors when running `zip` and `mtr` very recently (`gdb` says `__mbstowcs_chk` and `__snprintf_chk` respectively are failing). Odd if coincidence…

Edit: `mtr` indeed got [some `snprintf` related fixes](https://github.com/traviscross/mtr/commit/5908af4c19188cb17b62f23368b6ef462831a0cb) recentish.
