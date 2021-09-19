From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Sun, 19 Sep 2021 16:42:50 +0000
Message-ID: <102547.c922502493@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-922502493
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does pw-play work? (`pw-play somefile.wav`) The DBus error on the first line of that log looks suspicious to me.

Also note that master recently merged 0.3.36, which erroneously still reports 0.3.35 as its version so you'll have to `readlink $(which pw-play)` to which version you actually have. It doesn't seem like that build has made it to unstable yet, though.
