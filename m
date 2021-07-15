From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xscreensaver warning
Date: Thu, 15 Jul 2021 19:45:29 +0000
Message-ID: <130218.c880965870@nixpkgs.nixlore.dev>
In-Reply-To: <130218@nixpkgs.nixlore.dev>
References: <130218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130218#issuecomment-880965870
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fairly new to nixos and not sure how it should work, but the problem is that even if I create suid wrapper myself (in `/run/wrappers/bin`, available in PATH) `xscreensaver` doesn't use it. It stops complaining if I call this wrapper myself before starting `xscreensaver`, but not sure if it's correct way to do it and it really takes effect.
