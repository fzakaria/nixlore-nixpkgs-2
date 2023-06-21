From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] GNOME updates 2023-06-20
Date: Wed, 21 Jun 2023 12:51:23 +0000
Message-ID: <238782.r1490665242@nixpkgs.nixlore.dev>
In-Reply-To: <238782@nixpkgs.nixlore.dev>
References: <238782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238782#pullrequestreview-1490665242
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changelogs look okay:

- g-v-e: the [newly added scanlines effect](https://gitlab.gnome.org/GNOME/gnome-video-effects/-/commit/b33de1a7238f36259c217030e5236a661320e95f) depends on frei0r, which is [part of gst-plugins-bad](https://gstreamer.freedesktop.org/documentation/frei0r/index.html). Cheese (the only consumer of g-v-e) already pulls that in. I have not been able to test it because Cheese does not work with v4l2loopback.
- I tested Cambalache, successfully adding WebKitGTK widgets in GTK 3 and GTK 4 projects.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
