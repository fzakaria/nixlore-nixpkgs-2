From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia prime offload does not seem to work with wayland
Date: Mon, 01 Feb 2021 13:08:01 +0000
Message-ID: <90152.c770844300@nixpkgs.nixlore.dev>
In-Reply-To: <90152@nixpkgs.nixlore.dev>
References: <90152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90152#issuecomment-770844300
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I updated the issue, as the source issue is regarding having issues when using wayland/sway.

Then I'm afraid that we can not do anything on NixOS side, NVIDIA documentation about prime does not show anything related to Wayland, and from a quick search Wayland does not seem to support NVIDIA propietary drivers too.

http://download.nvidia.com/XFree86/Linux-x86_64/435.17/README/primerenderoffload.html # PRIME doc

https://github.com/swaywm/sway/issues/490 # Sway issue ref

https://forums.developer.nvidia.com/t/wayland-support/81296/23 # Some tips to ongoing development for wayland
