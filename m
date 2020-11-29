From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: fix cross-compilation
Date: Sun, 29 Nov 2020 09:31:11 +0000
Message-ID: <91422.rc532181873@nixpkgs.nixlore.dev>
In-Reply-To: <91422.rc447607364@nixpkgs.nixlore.dev>
References: <91422@nixpkgs.nixlore.dev> <91422.rc447607364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91422#discussion_r532181873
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

I heard scary things about dnsmasq upstream. Apparently the are pihole maintainer have better means to send fixes to dnsmasq upstream.
