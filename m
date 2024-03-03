From: "loco-choco" <loco-choco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/monado: init
Date: Sun, 03 Mar 2024 22:59:29 +0000
Message-ID: <245005.c1975388290@nixpkgs.nixlore.dev>
In-Reply-To: <245005@nixpkgs.nixlore.dev>
References: <245005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245005#issuecomment-1975388290
X-GitHub-Login: loco-choco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I could look into it, but it wouldn't be in scope for this PR I think
> 
> Okay, thank you. I'll look into it a bit more myself.

I was able to get a build of monado's version of basalt [here](https://github.com/loco-choco/visual-slams-nix/blob/main/visual-slams/basalt/default.nix), it uses an older version of pangolin, and some packages that aren't packaged in nix like Sophus. I just need to test it with monado to see if it is actually working.
