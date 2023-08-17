From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixVersions.stable: 2.15 -> 2.17
Date: Thu, 17 Aug 2023 13:59:31 +0000
Message-ID: <247475.c1682340279@nixpkgs.nixlore.dev>
In-Reply-To: <247475@nixpkgs.nixlore.dev>
References: <247475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247475#issuecomment-1682340279
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RaitoBezarius I think you're mostly right, but IMO your argument is backwards.

I agree this is backward.

> 
> I think Nix needs an integration test gating releases that checks what happens when the release is used in nixpkgs, and what the broad impact will be.

I would love this and release candidates maybe.

> The current cycle of:
> 
> 1. Nix releases `2.x`
> 2. We import it into `nixpkgs`
> 3. A bunch of things break, we report and fix them upstream (i.e. in Nix)
> 4. Nix releases `2.(x+1)` with the fixes
> 5. We import it into `nixpkgs`
> 6. There were other things in the release, which break a bunch of things
> 7. ...
> 
> Is not really sustainable.

I agree.

The problem is that I am not really in a position to say what to do to Nix developers (or Nix core team), I try to communicate what I feel is needed for NixOS and inside of nixpkgs and I adjust with the reality.
Currently, I do not feel like this is realistic to require this from the Nix core team, so the backward argument is the only thing I have right now. But if I am missing something in your proposal to make what the forward argument realistic, please let me know, we should document this instead :).
