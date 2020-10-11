From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] plasma5: printer dialog not working
Date: Sun, 11 Oct 2020 09:34:27 +0000
Message-ID: <98536.c706677246@nixpkgs.nixlore.dev>
In-Reply-To: <98536@nixpkgs.nixlore.dev>
References: <98536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98536#issuecomment-706677246
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel I drafted some requirements and printing was one of them https://github.com/NixOS/nixpkgs/issues/99648#issuecomment-703933134. It seems it has been reported in the Q.A confirming it doesn't work https://github.com/NixOS/nixpkgs/issues/99648#issuecomment-706641386. I do get there is a workaround, but I think printing is just one of those things that people get super annoyed when broken (lol, and printing in general). 

I think the issue is just that qtquick is missing https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/kde/print-manager.nix. Easy enough to block on if that's true.
