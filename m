From: "wesnel" <wesnel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-redis: 2.17.0 -> 2.18.1
Date: Tue, 13 Sep 2022 02:23:10 +0000
Message-ID: <190635.r1105029721@nixpkgs.nixlore.dev>
In-Reply-To: <190635@nixpkgs.nixlore.dev>
References: <190635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190635#pullrequestreview-1105029721
X-GitHub-Login: wesnel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks good, although i was confused about one thing related to the bot that made this pull request.

when i run the following command for testing,
```
nix-build -A riot-redis https://github.com/r-ryantm/nixpkgs/archive/58ff3e03e2e45fe462f911a7db5ec6ceec5c0c8b.tar.gz
```
i see that `riot-redis` ends up with the following nix store path:
```
/nix/store/aza9s5lyghrqlyzyl5hj8sx7ia2xpj48-riot-redis-2.18.1
```
however, in this pull request's description, i see a different nix store path mentioned:
```
/nix/store/apiq1avk9j7kmw2kix3m7ymmrx7x71g0-riot-redis-2.18.1
```
is this a bug with the bot?

Reviewed-by: wesnel <wesnel@users.noreply.github.com>
