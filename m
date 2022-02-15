From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clapper should depend on gstreamer-vaapi for hardware acceleration
Date: Tue, 15 Feb 2022 00:29:54 +0000
Message-ID: <159952.c1039716964@nixpkgs.nixlore.dev>
In-Reply-To: <159952@nixpkgs.nixlore.dev>
References: <159952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159952#issuecomment-1039716964
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Rafostar/clapper/wiki/Hardware-acceleration#amdintel says "GStreamer now has two different plugins that provide hardware acceleration vaapi (provided by [gstreamer-vaapi](https://gitlab.freedesktop.org/gstreamer/gstreamer-vaapi)) and newer va (part of [gst-plugins-bad](https://gitlab.freedesktop.org/gstreamer/gst-plugins-bad)). Starting with GStreamer 1.19.1, Clapper gradually enables and uses new va decoders by default." so maybe this is fixed, now that gstreamer 1.20 has been released.
