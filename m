From: "karmanyaahm" <karmanyaahm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/kubo: unmount on stop
Date: Mon, 06 Feb 2023 00:35:54 +0000
Message-ID: <213816.c1418323949@nixpkgs.nixlore.dev>
In-Reply-To: <213816@nixpkgs.nixlore.dev>
References: <213816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213816#issuecomment-1418323949
X-GitHub-Login: karmanyaahm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So that means, that the fuse functionality is no longer broken, right?

If I set the previous `ipfs add` to output a `--cid-version=1` (not version 0, the default) it does work. It also works fine for the files I'm personally using. Since this is an IPFS bug, not Nix, I'd suggest that we apply the workaround.
