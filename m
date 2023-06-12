From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fzf 0.39.0 missing runtime dependency bc
Date: Mon, 12 Jun 2023 18:09:35 +0000
Message-ID: <225579.c1587830685@nixpkgs.nixlore.dev>
In-Reply-To: <225579@nixpkgs.nixlore.dev>
References: <225579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225579#issuecomment-1587830685
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks @msfjarvis. I'm pretty new, is there any doc how I could test this on my machine?

If you're using Nix channels then you can replace your `nixpkgs` channel with `https://github.com/msfjarvis/nixpkgs/archive/refs/heads/hs/fix-fzf-tmux.tar.gz` and rebuild, which will build all your packages from my PR branch, including `fzf`.

If you're using Nix Flakes then you can change the nixpkgs input to be `github:msfjarvis/nixpkgs/hs/fix-fzf-tmux` which has the same effect.
