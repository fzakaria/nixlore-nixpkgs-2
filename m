From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: fix cross-compilation
Date: Thu, 02 Jul 2020 23:02:57 +0000
Message-ID: <91422.rc449302285@nixpkgs.nixlore.dev>
In-Reply-To: <91422.rc447607364@nixpkgs.nixlore.dev>
References: <91422@nixpkgs.nixlore.dev> <91422.rc447607364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91422#discussion_r449302285
X-GitHub-Login: Ericson2314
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

Hmm http://lists.thekelleys.org.uk/pipermail/dnsmasq-discuss/ @betaboon's message didn't seem to pop up yet. Maybe it is awaiting moderation?
