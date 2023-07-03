From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.matplotlib-sixel: add imagemagick runtime dependency
Date: Mon, 03 Jul 2023 06:02:28 +0000
Message-ID: <240733.c1617412334@nixpkgs.nixlore.dev>
In-Reply-To: <240733@nixpkgs.nixlore.dev>
References: <240733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240733#issuecomment-1617412334
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can we rather patch https://github.com/jonathf/matplotlib-sixel/blob/master/sixel/sixel.py#L26C17-L26C24 ?

Understood. I used `substituteInPlace` in the `postPatch` phase. Is it ok ?
