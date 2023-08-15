From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noson: fix pulse audio streaming support
Date: Tue, 15 Aug 2023 11:37:15 +0000
Message-ID: <246851.r1578386601@nixpkgs.nixlore.dev>
In-Reply-To: <246851@nixpkgs.nixlore.dev>
References: <246851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246851#pullrequestreview-1578386601
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me.

I'm a bit conflicted around using `wrapQtApp` on `noson-cli`, since it's _not_ a Qt app... but it _does_ need the `LD_LIBRARY_PATH` wrapper to find `libpulse-simple.so.0`.

It feels like there _should_ be a cleaner way to do this, but I'm not sure what it is.

Reviewed-by: callahad <callahad@users.noreply.github.com>
