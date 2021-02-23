From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trafficserver: init at 9.0.0
Date: Tue, 23 Feb 2021 11:49:44 +0000
Message-ID: <114090.c784145362@nixpkgs.nixlore.dev>
In-Reply-To: <114090@nixpkgs.nixlore.dev>
References: <114090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114090#issuecomment-784145362
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * Your file needs to be nixpkgs-fmt-ed
> > * We put pname above version
> > * We generally put smaller arrays on one line
> 
> These are all not reqirements for contributing as we don't have a formatting policy atm.

@sternenseemann
This might go a bit too far off track but:

I thought referring to `nixpkgs-fmt` was easier IMO than saying to indent the lines 19-21

Also it may not be in contributing but it's very common for changes to be requested even if it's not specifically defined in contributing.
I've been asked to change gemini links to https but that's not a `CONTRIBUTING.md` requirement

This fits `CONTRIBUTING.md` and the non-existant formatting requirements but no reviewer I'm familiar with would merge it

```nix
{ stdenv, lib }:




stdenv.mkDerivation
rec {
        version = "X";
pname = "X";

  # src stuff

  meta = with lib; {
homepage = "https://something";
  maintainers = with maintainers; [ someone ];
  license = licenses.mit;};
}
```
