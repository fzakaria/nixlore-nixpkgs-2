From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing erlang native interface
Date: Wed, 04 Aug 2021 09:04:46 +0000
Message-ID: <132572.c892493128@nixpkgs.nixlore.dev>
In-Reply-To: <132572@nixpkgs.nixlore.dev>
References: <132572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132572#issuecomment-892493128
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not an erlang expert by any stretch.
Looking at this hacker news thread it says that erl_interface was deprecated with otp 23
https://news.ycombinator.com/item?id=23166554
it says that things have moved to a newer `ei_` interface.

On the nixpkgs side of things, we are not doing anything different for compilation of 21 to 24. So if it is missing it is probably a deprecation upstream.

@dlesl sorry to bother you with this, but you might know more about this issue.
