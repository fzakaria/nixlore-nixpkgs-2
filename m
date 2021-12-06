From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support both latest version and LTS version of QGis
Date: Mon, 06 Dec 2021 23:15:16 +0000
Message-ID: <148213.c987345762@nixpkgs.nixlore.dev>
In-Reply-To: <148213@nixpkgs.nixlore.dev>
References: <148213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148213#issuecomment-987345762
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For QGIS >= 3.18 we need to set the `WITH_PDAL=TRUE` cmake variable.

See https://github.com/archlinux/svntogit-community/blob/packages/qgis/trunk/PKGBUILD#L48
