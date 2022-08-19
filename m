From: "elliottslaughter" <elliottslaughter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terra: 1.0.4 -> 1.0.5
Date: Fri, 19 Aug 2022 16:34:52 +0000
Message-ID: <187065.c1220873572@nixpkgs.nixlore.dev>
In-Reply-To: <187065@nixpkgs.nixlore.dev>
References: <187065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187065#issuecomment-1220873572
X-GitHub-Login: elliottslaughter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Darwin AArch64 tests failed Terra's test suite. I have since gotten in contact with a Terra user who has confirmed this exists outside of Nix as well. Unfortunately, I have no M1 hardware, so I'm not in a position to debug that at the moment.

Maybe I could try `platforms.x86_64 + platforms.linux`? Darwin x86_64 should be working.
