From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_17-bin: add support for aarch64-darwin
Date: Wed, 05 Jan 2022 09:19:30 +0000
Message-ID: <152840.c1005511730@nixpkgs.nixlore.dev>
In-Reply-To: <152840@nixpkgs.nixlore.dev>
References: <152840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152840#issuecomment-1005511730
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the slow response.

On Fri 31 Dec 2021, Samuel Ainsworth wrote:
> 
> Yes, the correctness of Julia's numerics is of paramount importance to me, and a number of those tests are failing on aarch64-darwin independent of the nix build.
> 
> I'm going to switch this to a "draft" PR with the intention of revisiting once Julia actually passes its own test suite on aarch64-darwin. In the meantime I'm not sure that I can trust Julia running on aarch64-darwin even if I managed to get it packaged.

I think as an outcome given the circumstances, this is fair. Hopefully it will only be a matter of a month or two at most until we see movement here as I suspect there will be an increasing pressure mounting on the upstream from the rather sizeable body of macOS users.
