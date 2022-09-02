From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.libuv fails to build
Date: Fri, 02 Sep 2022 17:07:27 +0000
Message-ID: <189180.c1235729745@nixpkgs.nixlore.dev>
In-Reply-To: <189180@nixpkgs.nixlore.dev>
References: <189180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189180#issuecomment-1235729745
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I looked into static linking and upstream issue. I think we can apply patch on our end for this.

I also remember reading something like "if you set passthrough on static libraries ofborg will fail if the build of that static library fails".

Would probably be good to do that.
