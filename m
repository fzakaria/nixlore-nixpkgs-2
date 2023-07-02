From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jool: add service for setting up SIIT/NAT64
Date: Sun, 02 Jul 2023 12:01:57 +0000
Message-ID: <240982.c1616620697@nixpkgs.nixlore.dev>
In-Reply-To: <240982@nixpkgs.nixlore.dev>
References: <240982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240982#issuecomment-1616620697
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm also toying with the idea of supporting multiple instances for both translator types, wdyt?
> 
> It should be easy to add, but I'm not sure I understand the point of having more than one instance on the same machine. If it's not commonly used I would prefer to keep the module simpler.

I'd say to implement https://datatracker.ietf.org/doc/html/rfc7755 -- it would be very helpful. :)
