From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyqt6: init
Date: Sun, 05 Jun 2022 22:49:22 +0000
Message-ID: <175510.c1146897206@nixpkgs.nixlore.dev>
In-Reply-To: <175510@nixpkgs.nixlore.dev>
References: <175510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175510#issuecomment-1146897206
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> your `sip-build` solution looks better

unfortunately it still relies on the combined derivation hack, but if we could finish porting pyqtbuild to cmake, I think that would do it. I've at least got the package to build. Just need to find a reasonable solution for the hack now. And also figure out whats going on here https://github.com/NixOS/nixpkgs/pull/175306#issuecomment-1146857377 (for pyqt-webengine)
