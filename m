From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix NixOS cross compilation: Revert "[nix-update-cpan] perlPackages.HTTPDaemon: 6.01 -> 6.12"
Date: Wed, 27 Jan 2021 08:21:15 +0000
Message-ID: <110908.r577081156@nixpkgs.nixlore.dev>
In-Reply-To: <110908@nixpkgs.nixlore.dev>
References: <110908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110908#pullrequestreview-577081156
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, This doesn't solve the problem I believe, since it's `perlPackages.ModuleBuild` that fails to cross build and it's pulled in via `perlPackages.HTMLTagCloud` as well. I'd need to look a bit more closely at this issue.

In the meanwhile, as @lopsided98 suggested in https://github.com/NixOS/nixpkgs/issues/66741, maybe it's worth considering settting `perlSupport = false` for `git`?
