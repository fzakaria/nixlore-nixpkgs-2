From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: fix cross-compilation
Date: Tue, 30 Jun 2020 11:20:42 +0000
Message-ID: <91422.rc447607364@nixpkgs.nixlore.dev>
In-Reply-To: <91422.patch.65ce697d10fa@nixpkgs.nixlore.dev>
References: <91422@nixpkgs.nixlore.dev> <91422.patch.65ce697d10fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91422#discussion_r447607364
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dnsmasq/makefile-defaults.patch b/pkgs/tools/networking/dnsmasq/makefile-defaults.patch
> @@ -0,0 +1,55 @@
> [...]
> ++XGETTEXT   ?= xgettext
> + 
> +-SRC = src
> +-PO  = po
> +-MAN = man
> ++SRC ?= src
> ++PO  ?= po
> ++MAN ?= man

Not sure if they want this on the dnsmasq list, but I assume it will be simple enough for the maintainers there to remove these 3 lines from the patch again.
