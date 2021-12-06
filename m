From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support both latest version and LTS version of QGis
Date: Mon, 06 Dec 2021 18:42:53 +0000
Message-ID: <148213.c987055395@nixpkgs.nixlore.dev>
In-Reply-To: <148213@nixpkgs.nixlore.dev>
References: <148213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148213#issuecomment-987055395
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes please. 

QGIS 3.18 adds support for viewing point cloud data, that was released in February.

There are also two shortcomings with the QGIS as packaged that I know about.

1. grass is not enabled, which severally limits the processing algorithms you can use. I know I fixed this at some point so it's a shame that this support has regressed.
2. The 3D viewer doesn't work.
