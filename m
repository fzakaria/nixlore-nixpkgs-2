From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xsimd: 9.0.1 -> 11.1.0
Date: Mon, 31 Jul 2023 07:53:41 +0000
Message-ID: <246200.c1657857863@nixpkgs.nixlore.dev>
In-Reply-To: <246200@nixpkgs.nixlore.dev>
References: <246200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246200#issuecomment-1657857863
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report @risicle . Indeed there's another upstream issue with the tests. I now disabled only the tests that fail on darwin, not by disabling their entire files, but with a patch. I tested the patch on Linux. So I hope it's OK now.

@ofborg build xsimd
