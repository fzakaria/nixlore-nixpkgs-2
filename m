From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio Support for Dell XPS 17 9700
Date: Sat, 14 Aug 2021 05:49:42 +0000
Message-ID: <130882.c898830847@nixpkgs.nixlore.dev>
In-Reply-To: <130882@nixpkgs.nixlore.dev>
References: <130882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130882#issuecomment-898830847
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, here is my working build: https://github.com/IvanMalison/nixpkgs/tree/soundwire

IIRC, it might be a little sloppy right now but it does build. Thanks for all the advice in helping me figure out how to make that work @Mic92 . Looks like the reason it ultimately didn't work is that the additional kernel flags that @workflow found were ALSO needed.
