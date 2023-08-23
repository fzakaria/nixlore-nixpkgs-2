From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to export drawio diagram using the CLI
Date: Wed, 23 Aug 2023 19:06:15 +0000
Message-ID: <250986.c1690494409@nixpkgs.nixlore.dev>
In-Reply-To: <250986@nixpkgs.nixlore.dev>
References: <250986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250986#issuecomment-1690494409
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the problem.
I suppose you are running using xwayland.
Try setting NIXOS_OZONE_WL to use the native wayland electron version. The parameters is not added correctly by the wrapper resulting it to take the parameter as an input file in this specific case.
Don't know at the moment how to solve this.
