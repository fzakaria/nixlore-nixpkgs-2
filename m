From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] folly: 2019.11.11.00 -> 2020.09.28.00, fix build
Date: Sun, 04 Oct 2020 22:43:15 +0000
Message-ID: <99133.c703326414@nixpkgs.nixlore.dev>
In-Reply-To: <99133@nixpkgs.nixlore.dev>
References: <99133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99133#issuecomment-703326414
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason for this to be a static library, or has it just not been changed from its default? Adding `"-DBUILD_SHARED_LIBS=ON"` to `cmakeFlags` ought to build a shared library.

None that I know of. Let's ask the maintainers @abbradar @pierreis (I guess I should've pinged them way earlier…)
