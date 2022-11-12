From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pybind11: don't build tests if cross compiling
Date: Sat, 12 Nov 2022 17:39:05 +0000
Message-ID: <200845.c1312535634@nixpkgs.nixlore.dev>
In-Reply-To: <200845@nixpkgs.nixlore.dev>
References: <200845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200845#issuecomment-1312535634
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I see, I didn't realize that the tests were the only things triggering the failure. I'm now wondering if we even need my PR, since it will have no real effect with the tests disabled.
