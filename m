From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hashlink - virtual machine for Haxe development
Date: Mon, 11 Apr 2022 16:50:37 +0000
Message-ID: <168248.c1095296728@nixpkgs.nixlore.dev>
In-Reply-To: <168248@nixpkgs.nixlore.dev>
References: <168248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168248#issuecomment-1095296728
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really familiar with the Haxe ecosystem, but the Arch build for Hashlink suggested that this packaging task seemed simple enough (no complex build system, just a Makefile, no dependencies on other parts of the Haxe ecosystem) so that I could do it. Glad that I could be of help. :-) Thank you for your issue contributions!

While the pull request is not yet merged, you can use hashlink as follows:

> nix-shell -I nixpkgs=https://github.com/iblech/nixpkgs/archive/patch-hashlink.tar.gz -p hashlink

(Be wary that commands like this can cause the execution of arbitrary code, so in principle one should use these only with trusted repositories.)
