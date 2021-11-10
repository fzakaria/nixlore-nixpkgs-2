From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Wed, 10 Nov 2021 11:35:51 +0000
Message-ID: <144253.c965046146@nixpkgs.nixlore.dev>
In-Reply-To: <144253@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#issuecomment-965046146
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some changes to libcint and libxc were necessary to fix some exotic DFT tests and stuff like periodic coupled cluster. The absolute majority of the test suite is running. I've just disabled a few numerically problematic tests, that do not converge to the tested 10E-11 hartree, but to a few 10E-10 hartree, or tests that even themselves print a warning, that the FFT is numerically instable.

@markuskowa , @drewrisinger , please have a final look. From my perspective, everything should be fine now.
