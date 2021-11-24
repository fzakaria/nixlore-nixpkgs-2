From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] meson: 0.57.1 -> 0.60.3, gst-plugins-base 1.18.4 -> 1.18.5
Date: Wed, 24 Nov 2021 16:38:41 +0000
Message-ID: <144779.c978044067@nixpkgs.nixlore.dev>
In-Reply-To: <144779@nixpkgs.nixlore.dev>
References: <144779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144779#issuecomment-978044067
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shared-mime-info fails to build with Meson ≥0.60.0.  There's a [fix](https://gitlab.freedesktop.org/xdg/shared-mime-info/-/merge_requests/162) in progress upstream, but it's quite a big change and difficult to backport, so I think we should wait and see what happens.  Last activity was only a couple of days ago anyway.
