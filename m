From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-subtitles: init at 1.7.2
Date: Thu, 13 Aug 2020 09:00:54 +0000
Message-ID: <95098.c673356467@nixpkgs.nixlore.dev>
In-Reply-To: <95098@nixpkgs.nixlore.dev>
References: <95098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95098#issuecomment-673356467
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You are still doing far too much work that should be done by `autoreconfHook` and `wrapGAppsHook`. I made a short example in the direction I meant:

Thanks a lot for giving the example. I didn't quite get what happens in preFixup phase ... if you have some referrences it would be
of great help. Thank you.
> 

> It compiles and runs, but I didn't test it (it may require more dependencies for all functionality to work). Just meant as an example to show how these hooks work.

I added gstreamer and gst-plugins-bad in order for video playback to work.
