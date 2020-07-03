From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: fix cross-compilation
Date: Fri, 03 Jul 2020 07:11:46 +0000
Message-ID: <91422.rc449414993@nixpkgs.nixlore.dev>
In-Reply-To: <91422.rc447607364@nixpkgs.nixlore.dev>
References: <91422@nixpkgs.nixlore.dev> <91422.rc447607364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91422#discussion_r449414993
X-GitHub-Login: betaboon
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

i sent it twice, tried to register twice nothing worked :/ i guess i have to contact simon kelly directly :/
