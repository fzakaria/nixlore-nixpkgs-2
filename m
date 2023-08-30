From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] macaulay2: init at 1.22
Date: Wed, 30 Aug 2023 10:56:15 +0000
Message-ID: <251814.c1698939454@nixpkgs.nixlore.dev>
In-Reply-To: <251814@nixpkgs.nixlore.dev>
References: <251814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251814#issuecomment-1698939454
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now fixed `installPackage`, as well as the build failures on aarch64-linux and the darwins. Macaulay2 itself still won't work on the latter because `fflas-ffpack` is broken.
