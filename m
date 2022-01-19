From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix MTP support on KDE Plasma and Dolphin
Date: Wed, 19 Jan 2022 10:34:36 +0000
Message-ID: <155405.c1016300957@nixpkgs.nixlore.dev>
In-Reply-To: <155405@nixpkgs.nixlore.dev>
References: <155405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155405#issuecomment-1016300957
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, `/run/current-system/share/dbus-1/services/org.kde.kmtpd5.service` contains kio-extras instead of kio. Also, the file in the derivation itself seems  to not have changed (despite requiring a rebuild)
