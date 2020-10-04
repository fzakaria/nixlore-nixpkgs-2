From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tektoncd-cli: init at 0.13.0
Date: Sun, 04 Oct 2020 13:43:37 +0000
Message-ID: <95320.c703257852@nixpkgs.nixlore.dev>
In-Reply-To: <95320@nixpkgs.nixlore.dev>
References: <95320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95320#issuecomment-703257852
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR @mstrangfeld. I've been using a similar nix expression for a while myself, `tkn` is quite nice to use so far!

I've made a couple of changes/suggestions on a separate branch
https://github.com/06kellyjac/nixpkgs/commits/tektoncd-cli
Feel free to cherry-pick or copy/paste any you agree with.

I've successfully installed and ran `tkn version` for both your branch & my changes on nixos (x86_64) and archlinux (aarch64) (I can test it on macOS too maybe later today)

If you dont mind I'd be happy to maintain this with you. I'm down in the nixpkgs maintainers file as `jk`
