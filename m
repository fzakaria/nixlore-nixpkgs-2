From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some cross-compiled armv7l programs can't get stdout and stderr, causing segfaults
Date: Sat, 30 Oct 2021 10:33:17 +0000
Message-ID: <143791.c955187662@nixpkgs.nixlore.dev>
In-Reply-To: <143791@nixpkgs.nixlore.dev>
References: <143791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143791#issuecomment-955187662
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note also that `lddtree` (from `pax-utils`) is missing a fix because it wants `/bin/bash`.

fixed in [`c44c82d` (#142602)](https://github.com/NixOS/nixpkgs/pull/142602/commits/c44c82ddc500720cb0edf02a220f137afaaef65f)
