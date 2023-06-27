From: "ic4-y" <ic4-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Performance regression in Gnome 41.1 on kernel >=5.16.10 with AMDGPU driven Navi 14 based cards
Date: Tue, 27 Jun 2023 16:49:07 +0000
Message-ID: <169949.c1609887197@nixpkgs.nixlore.dev>
In-Reply-To: <169949@nixpkgs.nixlore.dev>
References: <169949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169949#issuecomment-1609887197
X-GitHub-Login: ic4-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anyone ever comes across this when running Gnome with a AMD Navi 14 card like the 5500 XT: there are now two issues on the Gnome and Freedesktop GitLab. Basically the problem is that the 5500 XT does not hold 60fps on the desktop due to some unknown reason.

https://gitlab.freedesktop.org/drm/amd/-/issues/2349

https://gitlab.gnome.org/GNOME/mutter/-/issues/2191
