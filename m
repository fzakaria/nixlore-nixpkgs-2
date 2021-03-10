From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libinput module failing to load, wanted `GLIBC_2.32` but have `glibc 2.31`
Date: Wed, 10 Mar 2021 11:15:46 +0000
Message-ID: <101457.c795267178@nixpkgs.nixlore.dev>
In-Reply-To: <101457@nixpkgs.nixlore.dev>
References: <101457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101457#issuecomment-795267178
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wondering if it's related.

I don't think so. This sounds like you need to reboot your system, because the mesa loader from `/run/opengl-driver/lib` is impure by design.
