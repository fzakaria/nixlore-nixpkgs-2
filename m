From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Mon, 19 Apr 2021 08:17:20 +0000
Message-ID: <117881.c822271771@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#issuecomment-822271771
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, thank you @samuela for the mbed TLS version bump. I have enabled the asserts for `1.6.nix` now.

I worked in all the above suggestions and pushed a new version. However, I also took the opportunity to move testing from the check phase to the install check phase (this was something I had planned further down the line anyway). This uncovered one issues with stripping (addressed) and also fortunately made some of the patches cleaner as the Julia install script resolved a subset of the shared library issues. Lastly, I added the promised README. Reviews and feedback is of course welcome, but at this stage with tests passing I would be about as confident as I can be that this can be merged; I can then move to PkgEvalNix to see how well the ecosystem works. Darwin still freaks me out though, no idea how much I can trust the tests passing for it.
