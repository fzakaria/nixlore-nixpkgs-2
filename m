From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3.pkgs.scipy: 1.10.1 -> 1.11.1 & more
Date: Sun, 30 Jul 2023 12:51:51 +0000
Message-ID: <239969.c1657132110@nixpkgs.nixlore.dev>
In-Reply-To: <239969@nixpkgs.nixlore.dev>
References: <239969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239969#issuecomment-1657132110
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please recheck the build steps for the linked builds. They are very much related.
> 
> [hydra.nixos.org/log/cwpjczjxjav1kyq5p1ilav93rkl0gd3a-python3.10-scipy-1.11.1.drv](https://hydra.nixos.org/log/cwpjczjxjav1kyq5p1ilav93rkl0gd3a-python3.10-scipy-1.11.1.drv)

I see. I'm still somewhat confused about the logs there (why is [this aarch64 log](https://hydra.nixos.org/log/7bip658158274pr1flx7aq24q9m8hr76-python3.10-scipy-1.11.1.drv) not failing like the others?). But in any case, in #246152 as well, the build fails like you linked, and I have no idea how to fix that issue :/. It's also hard to debug this without a real darwin machine. Maybe contact upstream?
