From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] perlPackages: Redo all metadata
Date: Mon, 22 Aug 2022 11:40:15 +0000
Message-ID: <187842.c1222235667@nixpkgs.nixlore.dev>
In-Reply-To: <187842@nixpkgs.nixlore.dev>
References: <187842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187842#issuecomment-1222235667
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Text::ParseWords` had the wrong pname and it wasn't found on metacpan. `Text-Parsewords` → `Text-ParseWords`.
`(gtk-)pipe-viewer` depends on that package.
