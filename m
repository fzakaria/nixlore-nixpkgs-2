From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calligra office build fails on unstable branch
Date: Sun, 26 Sep 2021 17:28:55 +0000
Message-ID: <137794.c927341395@nixpkgs.nixlore.dev>
In-Reply-To: <137794@nixpkgs.nixlore.dev>
References: <137794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137794#issuecomment-927341395
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra agrees it started failing in `master` in August: https://hydra.nixos.org/build/154262190.

Cc @Phreedom @ebzzry @zraexy 

Missing `FcPatternDestroy` sounds like a `fontconfig` underlinking. Trying to bisect.
