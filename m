From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: 8.9.1 -> 9.0.0
Date: Mon, 20 Feb 2023 19:48:49 +0000
Message-ID: <206240.c1437484183@nixpkgs.nixlore.dev>
In-Reply-To: <206240@nixpkgs.nixlore.dev>
References: <206240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206240#issuecomment-1437484183
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > With the interpreter fixes, I still cannot start GitKraken on Wayland (it worked before the update):
> > ```
> > $ gitkraken
> > [96242:0121/164716.352396:ERROR:sandbox_linux.cc(377)] InitializeSandbox() called with multiple threads in process gpu-process.
> > ```
> 
> DId you find a fix?

By the time this made it into`nixos-unstable`, this issue disappeared. I don't know why.
