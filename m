From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: fix util-linux dependencies in install script
Date: Fri, 05 May 2023 15:50:49 +0000
Message-ID: <227696.c1536452440@nixpkgs.nixlore.dev>
In-Reply-To: <227696@nixpkgs.nixlore.dev>
References: <227696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227696#issuecomment-1536452440
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `nixos-install` included in something that actively tries to minimize the closure size.
> 
> Such as? (That wouldn't already include util-linux or util-linuxMinimal)

I was indeed thinking about stuff that includes `util-linuxMinimal` which I believe minimal images could try actively to have rather than the full blown.

But I realize that util-linuxMinimal is sometimes the default, so I stand corrected.
