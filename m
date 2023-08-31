From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: 6.4.10 -> 6.4.11 (and higher versions) breaks TPMs on some machines
Date: Thu, 31 Aug 2023 19:16:34 +0000
Message-ID: <251967.c1701630837@nixpkgs.nixlore.dev>
In-Reply-To: <251967@nixpkgs.nixlore.dev>
References: <251967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251967#issuecomment-1701630837
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, sorry for assuming. Perhaps it is only specific TPMs are broken. This looks like a kernel bug or a regression. I wonder if it's worth it to bisect the kernel itself to find it.
