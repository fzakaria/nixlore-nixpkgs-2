From: "PlumpMath" <PlumpMath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] nbb: init at 0.5.103
Date: Thu, 19 May 2022 12:34:21 +0000
Message-ID: <173452.c1131629770@nixpkgs.nixlore.dev>
In-Reply-To: <173452@nixpkgs.nixlore.dev>
References: <173452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173452#issuecomment-1131629770
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a disadvantage in the nix ecosystem that modules are called only after entering the external node_path.  I only know how to use node2nix
about it...

https://github.com/svanderburg/node2nix/issues/294

Why did you exclude node2nix from the nix node package official documentation?  I wish I could go back to it now.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md

Is nix a problem with nodejs over the past few months?  There was and now the node2nix packages are installed well.  However, it is not imported even in node (of course in nbb). If there is a solution to that, someone would appreciate it.

Of course, if I can solve it, I'll change the code here.
