From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: 2.40 -> 2.41
Date: Fri, 04 Aug 2023 08:56:35 +0000
Message-ID: <246797.c1665271680@nixpkgs.nixlore.dev>
In-Reply-To: <246797@nixpkgs.nixlore.dev>
References: <246797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246797#issuecomment-1665271680
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Understandable but I don't think anyone expects you to do that.

If some critical core package breaks because of this, sure we might want to take a closer look/post-pone the binutils upgrade but for leaf-y packages, I'd say it's up to the maintainers of those individual packages to fix them for binutils 2.41. The most you could be expected to do there IMO is notify the maintainers and mark the package as broken if they don't respond but even that isn't commonly done (if at all).  
You already went out of your way to fix ffmpeg (I'd classify that as a critical core package), that's already more than I could expect you to do IMO.

I know you build tons of stuff all the time, so you probably have the resources to easily do this: If you can build a basic NixOS closure on x86 with this change, I think that'd be good enough for a start. Perhaps we'd want to get a full hydra eval on this going to make sure we haven't broken some niche in a major way but I don't know how much potential there is for breakage from binutils, so that might not even be necessary.
