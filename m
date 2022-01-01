From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] meson: 0.57.1 -> 0.60.3, gst-plugins-base 1.18.4 -> 1.18.5
Date: Sat, 01 Jan 2022 16:14:22 +0000
Message-ID: <144779.c1003579708@nixpkgs.nixlore.dev>
In-Reply-To: <144779@nixpkgs.nixlore.dev>
References: <144779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144779#issuecomment-1003579708
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since #150486 added support for multiple meson versions, do we want to continue supporting that and have this PR just change the default?

The end goal is to get rid of old Meson.

The other PR is to insert meson 0.60.x without disrupting the entire package base with unseen incompatibilities or mass rebuilds.

The next steps should be:
- changing the default to newest version
- fix problematic packages
- remove old meson

I have created a new issue addressing this specifically: #153082 (closed because the changes are huge to be handled by ofborg)
