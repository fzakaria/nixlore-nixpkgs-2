From: "Irate-Walrus" <Irate-Walrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing to start xdg-desktop-portal-gnome after logging on Gnome
Date: Tue, 04 Jul 2023 05:33:06 +0000
Message-ID: <206630.c1619521793@nixpkgs.nixlore.dev>
In-Reply-To: <206630@nixpkgs.nixlore.dev>
References: <206630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206630#issuecomment-1619521793
X-GitHub-Login: Irate-Walrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmmm. The work around to run:
> 
> ```
> systemctl --user mask xdg-desktop-portal-gnome
> ```
> 
> While not particularly great, it does at least seem to solve the immediate problem for me for now.

This worked for me, I've been having this issue using sway with gnome installed.
