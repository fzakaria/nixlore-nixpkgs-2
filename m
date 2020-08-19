From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-subtitles: init at 1.7.2
Date: Wed, 19 Aug 2020 18:27:51 +0000
Message-ID: <95098.c676588532@nixpkgs.nixlore.dev>
In-Reply-To: <95098@nixpkgs.nixlore.dev>
References: <95098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95098#issuecomment-676588532
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks a lot for giving the example. I didn't quite get what happens in preFixup phase ... if you have some referrences it would be of great help. Thank you.

It creates a library path for the given derivations. `gappsWrapperArgs` allows you to pass extra arguments to the wrapper. The nixpkgs manual has documentation on this:

https://nixos.org/nixpkgs/manual/#ssec-gnome-hooks

(Last part of the section.)

> I added gstreamer and gst-plugins-bad in order for video playback to work.

Ack.
