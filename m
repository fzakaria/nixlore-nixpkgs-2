From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt5: inherit from __splicedPackages to fix cross
Date: Mon, 01 May 2023 13:05:38 +0000
Message-ID: <220374.c1529692654@nixpkgs.nixlore.dev>
In-Reply-To: <220374@nixpkgs.nixlore.dev>
References: <220374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220374#issuecomment-1529692654
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Artturin this change may cause murmur to rebuild QT5 unnecessarily again if set to `environment.noXlibs = true;`?

it shouldn't
