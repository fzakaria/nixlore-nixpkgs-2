From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfram-engine: fix Qt
Date: Sat, 22 Oct 2022 14:12:47 +0000
Message-ID: <195814.r1151998046@nixpkgs.nixlore.dev>
In-Reply-To: <195814@nixpkgs.nixlore.dev>
References: <195814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195814#pullrequestreview-1151998046
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm surprised that `wolfram-notebook` and the `wolframplayer` segfault for you as they run properly on my system. In any case I agree that using `wrapQtApp` is desirable.

I've checked that with your patch the binaries do work on my systems as well.

Reviewed-by: fedeinthemix <fedeinthemix@users.noreply.github.com>
