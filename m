From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: fix cross-compilation
Date: Sat, 11 Jul 2020 12:14:53 +0000
Message-ID: <91422.rc453189158@nixpkgs.nixlore.dev>
In-Reply-To: <91422.rc447607364@nixpkgs.nixlore.dev>
References: <91422@nixpkgs.nixlore.dev> <91422.rc447607364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91422#discussion_r453189158
X-GitHub-Login: flokli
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

Yeah, I propose registering and re-sending - I assume the incoming message queue of unregistered mail adresses is not looked at:

> To control spam, only subscribers are allowed to post to the list.
