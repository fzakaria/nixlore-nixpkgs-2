From: "mcatanzaro" <mcatanzaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webkitgtk: Segfault when visiting specific page (possibly related to GStreamer)
Date: Thu, 10 Mar 2022 14:15:51 +0000
Message-ID: <163530.c1064109318@nixpkgs.nixlore.dev>
In-Reply-To: <163530@nixpkgs.nixlore.dev>
References: <163530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163530#issuecomment-1064109318
X-GitHub-Login: mcatanzaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks to the friendly people over in #webkitgtk, this could be related to GStreamer ticket [233230](https://bugs.webkit.org/show_bug.cgi?id=233230). If so, the issue should disappear once a more recent version of GStreamer is included with WebKitGTK upstream.

To clarify: that is a WebKit bug, not a GStreamer bug. And WebKitGTK does not bundle GStreamer.

That bug will be fixed in WebKitGTK 2.36.0, which should be released in 1-2 weeks. In the meantime, just install gst-plugins-bad.
