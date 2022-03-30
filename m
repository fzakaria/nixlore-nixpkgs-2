From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia udev process fails
Date: Wed, 30 Mar 2022 21:53:37 +0000
Message-ID: <165719.c1083662845@nixpkgs.nixlore.dev>
In-Reply-To: <165719@nixpkgs.nixlore.dev>
References: <165719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165719#issuecomment-1083662845
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got some cleanup commit(s): https://github.com/colemickens/nixpkgs/commits/cmpkgs

ctrl-f "nvidia". I've got a lot of cleanups in progress.

I still have flickering (I think it's a sway issue) but no crashing and actually, I somehow fixed EGL+Xwayland.

I'm not sure what you're experiencing though -- at least, I can't imagine why a failing udev rule would just cause gnome to crash. For the most part these rules seem to be setting permission on hotPLUG rather than unplug. But, I just got it to quiet down, I didn't investigate super thoroughly.
