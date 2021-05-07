From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: add GitHub only r packages
Date: Fri, 07 May 2021 22:41:23 +0000
Message-ID: <93883.c834831363@nixpkgs.nixlore.dev>
In-Reply-To: <93883@nixpkgs.nixlore.dev>
References: <93883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93883#issuecomment-834831363
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti @bcdarwin @cfhammill I'd also be willing to be a co-maintainer. I've reasonably frequently updated this package set and am a frequent user of R and it's packages in Nix.

As for this pull request, I also feel it's a bit too github specific and that it should be generalised, especially since the repository is cloned anyway to compute a hash so we may as well read the DESCRIPTION file from there.
