From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libstdcxx5: avoid gcc-11.2.0 as it ICEs on -Wtraditional cpp
Date: Sat, 30 Apr 2022 15:56:12 +0000
Message-ID: <170117.c1114010553@nixpkgs.nixlore.dev>
In-Reply-To: <170117@nixpkgs.nixlore.dev>
References: <170117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170117#issuecomment-1114010553
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's abandon in favour of `gcc-11.3.0`, it's already in `staging`: https://github.com/NixOS/nixpkgs/pull/170121. Should get to `master` in a few weeks.
