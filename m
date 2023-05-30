From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdal: 2.4.3 -> 2.5.4
Date: Tue, 30 May 2023 13:47:32 +0000
Message-ID: <215960.c1568467876@nixpkgs.nixlore.dev>
In-Reply-To: <215960@nixpkgs.nixlore.dev>
References: <215960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215960#issuecomment-1568467876
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 , this PR breaks GRASS which breaks QGIS which is very important geospatial software. Please consider reverting this change until GRASS is fixed. I reported the same breakage in https://github.com/NixOS/nixpkgs/pull/210588
