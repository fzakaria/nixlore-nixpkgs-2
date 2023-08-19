From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Python: change bootstrapping.
Date: Sat, 19 Aug 2023 21:57:24 +0000
Message-ID: <248866.c1685119276@nixpkgs.nixlore.dev>
In-Reply-To: <248866@nixpkgs.nixlore.dev>
References: <248866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248866#issuecomment-1685119276
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked through a good number of the failures and listed them at the top of https://github.com/NixOS/nixpkgs/issues/247287. The biggest improvement will be from fixing `home-assistant` packages (https://github.com/NixOS/nixpkgs/pull/250124). I'm not entirely sure where else we can get big improvements. I'd like to merge the outstanding PRs, merge those changes in `master` into `staging-next`, and then rebase on top again to get an up to date list of broken packages.
