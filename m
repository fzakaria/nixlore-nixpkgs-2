From: "marvix97" <marvix97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pentablet: Unify packages?
Date: Fri, 05 Jan 2024 20:30:14 +0000
Message-ID: <213263.c1879223352@nixpkgs.nixlore.dev>
In-Reply-To: <213263@nixpkgs.nixlore.dev>
References: <213263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213263#issuecomment-1879223352
X-GitHub-Login: marvix97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@altsalt I can confirm that the work area problem on wayland is in the driver and has nothing to do with the packaging, because it has done the same to me on both arch and fedora. That's probably because the driver application runs on xwayland, but the thing I know for sure is that it has to be fixed by xp-pen directly. 

I'd like to test the PR too with my Deco 02, but I'm new to nixos, so I'll have to figure out how to add it to my flake. 
I'll let you know if I'm able to
