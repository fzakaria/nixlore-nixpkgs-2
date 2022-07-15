From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GnuPG: Tools in $out/libexec inaccessible
Date: Fri, 15 Jul 2022 22:28:40 +0000
Message-ID: <181315.c1185996139@nixpkgs.nixlore.dev>
In-Reply-To: <181315@nixpkgs.nixlore.dev>
References: <181315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181315#issuecomment-1185996139
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a bug on our side 

Add /libexec to https://search.nixos.org/options?channel=22.05&show=environment.pathsToLink&from=0&size=50&sort=relevance&type=packages&query=Pathsto and they'll be available in 
/run/current-system/sw/libexec

Or preferably get the store path and use that
