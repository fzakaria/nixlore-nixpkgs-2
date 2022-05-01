From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 22.05 Feature Freeze
Date: Sun, 01 May 2022 03:55:51 +0000
Message-ID: <167025.c1114121353@nixpkgs.nixlore.dev>
In-Reply-To: <167025@nixpkgs.nixlore.dev>
References: <167025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167025#issuecomment-1114121353
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know we're already in the 3rd stage of the release schedule, but I would **highly** recommend we include these commits in 22.05, even if potentially breaking.
- #170991
- #170121

The GCC one is just a bugfix update, so should be fine, using GCC11 as default for riscv could potentially lead to unexpected behavior.
That said, it seems to only fix cross compiling and native compiling without side-effects from my own tests.
