From: "ManoftheSea" <ManoftheSea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python 3.10 - anyio 3.6.2
Date: Mon, 12 Jun 2023 18:23:38 +0000
Message-ID: <237398.c1587853599@nixpkgs.nixlore.dev>
In-Reply-To: <237398@nixpkgs.nixlore.dev>
References: <237398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237398#issuecomment-1587853599
X-GitHub-Login: ManoftheSea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additional context:
Lily helped me discover that I have "environment.noXlibs = true;" which causes an overlay for python.  And that the build is emulated with qemu-aarch64.

When this is set to false, the system is able to build from the cache.  So, should I close my error report, or is it still of use to fix?

github.com/ManoftheSea/SeaofDirac commit 1d2c209e5c1073ca352b631d7213093db7fa08a6 is the failing configuration.
