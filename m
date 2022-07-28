From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpsd: fix cross-compilation
Date: Thu, 28 Jul 2022 19:12:48 +0000
Message-ID: <182175.c1198534682@nixpkgs.nixlore.dev>
In-Reply-To: <182175@nixpkgs.nixlore.dev>
References: <182175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182175#issuecomment-1198534682
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, #182173 merged, so this can be tested now.  I've pushed an additional patch with a top-level entry for `gpsd {guiSupport=false;}`, so now:

@ofborg build pkgsCross.mips64el-linux-gnuabi64.gpsd-nogui

I can revert the addition of `gpsd-nogui` if having it in `top-level` is inappropriate.
