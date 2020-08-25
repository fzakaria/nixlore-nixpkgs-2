From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: use ::1 instead of anycast address
Date: Tue, 25 Aug 2020 19:41:04 +0000
Message-ID: <96250.c680231331@nixpkgs.nixlore.dev>
In-Reply-To: <96250@nixpkgs.nixlore.dev>
References: <96250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96250#issuecomment-680231331
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir, @primeos you are right and @primeos your guess for the anycast address was correct, at least the test succeeds for me now when switching the router address to `::1` instead of `::`. I'll update the PR.
