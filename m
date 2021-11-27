From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch` crashes/quits DE/WM
Date: Sat, 27 Nov 2021 16:37:11 +0000
Message-ID: <146727.c980688040@nixpkgs.nixlore.dev>
In-Reply-To: <146727@nixpkgs.nixlore.dev>
References: <146727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146727#issuecomment-980688040
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One is restarting too many graphical-related services (probably introduced by #141192)

I finally had time to look at this and it is indeed caused by #141192 as I feared. I recommend to revert it ASAP: https://github.com/NixOS/nixpkgs/pull/147609
