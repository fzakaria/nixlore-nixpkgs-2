From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adcli: init at 0.9.1
Date: Thu, 14 Jul 2022 11:58:03 +0000
Message-ID: <181261.c1184359896@nixpkgs.nixlore.dev>
In-Reply-To: <181261@nixpkgs.nixlore.dev>
References: <181261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181261#issuecomment-1184359896
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azahi Done; although I had to override installPhase as `make install` was installing to `$out/sbin` by default (and the stdenv installer was doing something on top of that) so a simple `rm` or `unlink` wasn't working out
