From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slack crashes at start
Date: Tue, 22 Feb 2022 19:57:17 +0000
Message-ID: <161402.c1048160009@nixpkgs.nixlore.dev>
In-Reply-To: <161402@nixpkgs.nixlore.dev>
References: <161402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161402#issuecomment-1048160009
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm odd, v4.23 only is packaged with the one electron, but presumably with differing dependent libs.

And indeed when I run it with `NIXOS_OZONE_WL=  slack`, it doesn't crash (but is mega fuzzy).

So the only logical conclusion is that one of the dependency libraries had a breaking change? Somewhere between Feb 12 and now?
