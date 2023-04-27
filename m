From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-bad: remove gstmicrodns
Date: Thu, 27 Apr 2023 22:33:32 +0000
Message-ID: <226503.c1526644917@nixpkgs.nixlore.dev>
In-Reply-To: <226503@nixpkgs.nixlore.dev>
References: <226503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226503#issuecomment-1526644917
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to make this conditional at least (like `bluezSupport`)? I don't care for the plugin myself, but just in case someone does, it would be nice to give them a way to enable it without complicated overrides

> Debian and its downstreams do (https://salsa.debian.org/gstreamer-team/gst-plugins-bad1.0/-/blob/master/debian/rules#L36). I haven't checked others.

RHEL-derivatives also have it disabled (along with quite a few other plugins) and debatably Fedora, since Fedora has a `-extras` package which all of lesser-used plugins are in. Gentoo and Arch leave it enabled
