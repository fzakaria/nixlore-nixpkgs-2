From: "adrianparvino" <adrianparvino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python36Packages.scipy: segmentation fault when running tests
Date: Mon, 19 Oct 2020 20:42:47 +0000
Message-ID: <92458.c712430541@nixpkgs.nixlore.dev>
In-Reply-To: <92458@nixpkgs.nixlore.dev>
References: <92458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92458#issuecomment-712430541
X-GitHub-Login: adrianparvino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the fix is contained in:
https://github.com/xianyi/OpenBLAS/pull/2729
and upstream tracking issue is:
https://github.com/xianyi/OpenBLAS/issues/2728
and Debian issue:
https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=966463
