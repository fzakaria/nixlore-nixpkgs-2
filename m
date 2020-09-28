From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc won't bootstrap on aarch64-linux anymore
Date: Mon, 28 Sep 2020 07:29:42 +0000
Message-ID: <97407.c699832474@nixpkgs.nixlore.dev>
In-Reply-To: <97407@nixpkgs.nixlore.dev>
References: <97407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97407#issuecomment-699832474
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer what kind of timeline are we looking at for 20.09? I don't think anyone has found a workaround for this issue which could be implemented in a short amount of time (@peti reported that reverting patchelf doesn't work, some people have reported that disabling stripping doesn't work, etc.). The only way forward I'm currently seeing is getting a patchelf fix in (and I've documented what I think could be done reasonably easily in nixos/patchelf#244), and that's assuming that's sufficient to solve the problem.
