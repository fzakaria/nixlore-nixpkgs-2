From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam-packages: drop erlang R18 R19 R20
Date: Thu, 20 May 2021 23:51:31 +0000
Message-ID: <123333.c845555512@nixpkgs.nixlore.dev>
In-Reply-To: <123333@nixpkgs.nixlore.dev>
References: <123333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123333#issuecomment-845555512
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DianaOlympos no rush! Thanks a lot for taking the time to do this!

@dlesl I like the idea to drop more versions. However, elixir's deprecation schedule keeps 1.7 around for 6 more months and minimum OTP is 19. Regarding this, I would say, let's keep one version of rebar3 and keep OTP 19 as well. erlang users, would know what version they need to use. As long as the default erlang is the correct version, then a user would have to go out of his way to make a mistake.
