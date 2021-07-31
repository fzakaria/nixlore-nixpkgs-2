From: "int-index" <int-index@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libdevil+pkgsMusl: cannot find -ldeflate
Date: Sat, 31 Jul 2021 17:18:32 +0000
Message-ID: <132218.c890378099@nixpkgs.nixlore.dev>
In-Reply-To: <132218@nixpkgs.nixlore.dev>
References: <132218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132218#issuecomment-890378099
X-GitHub-Login: int-index
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, no. Grepping through `libdevil` sources, I see no mention of `libdeflate`. So it has got to be one of the overrides doing the wrong thing.
