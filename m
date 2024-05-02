From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Thu, 02 May 2024 13:45:08 +0000
Message-ID: <216245.c2090541315@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-2090541315
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Welp, I tested it again after restarting my laptop and the issue came back and completely locks up logging into KDE 👀
> 
> > 
> 
> > Quick edit again: It feels very intermittent.. after forcibly killing the process and trying to run sudo, it seems to work and properly time out (for when I cover the camera's len).. but if I try to authenticate with my face it gets stuck again. It seems like once it sees your face it just completely breaks at any point; but if you cover the camera it will time itself out
> 
> > 
> 
> > Second edit: Also a big thing I notice is when I run `sudo howdy test`, the process just completely lock up if it sees my face _at any point_. Killing `.howdy-wrapped` and **all** python3 instances will make the entire process die and free up the camera again. It looks like there's a python process that gets left behind and it'll just continuously run forever.. really unsure what's causing it
> 
> 
> 
> Is this still an issue? It could be related to OpenBLAS and OpenCV conflicting. See https://github.com/NixOS/nixpkgs/issues/277004#issuecomment-2089402825.

Yeah it's still an issue, maybe your finding could help the entire issue along! Especially since I have seen antinn mg e else having the issue in upstream
