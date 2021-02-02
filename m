From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wally-cli hangs and makes keyboard unresponsive
Date: Tue, 02 Feb 2021 02:21:21 +0000
Message-ID: <111199.c771300364@nixpkgs.nixlore.dev>
In-Reply-To: <111199@nixpkgs.nixlore.dev>
References: <111199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111199#issuecomment-771300364
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a really good point - I think even the working method I'm using is outdated; there's actually a built-in ZSA module in NixOS now: https://github.com/NixOS/nixpkgs/pull/91203
Clearly we're in need of some better documentation, so I went ahead and created a wiki page for this: https://nixos.wiki/wiki/ZSA_Keyboards
