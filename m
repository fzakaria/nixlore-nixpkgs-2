From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] binutils: 2.35.1 -> 2.38
Date: Fri, 20 Aug 2021 21:02:42 +0000
Message-ID: <134917.c902955554@nixpkgs.nixlore.dev>
In-Reply-To: <134917@nixpkgs.nixlore.dev>
References: <134917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134917#issuecomment-902955554
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like there are more failures: 

https://hydra.nixos.org/build/150347265/nixlog/1/tail

Which is caused by:

https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=981072

It seems that will need manual patching to replace `ar clq` with `ar cl`.
