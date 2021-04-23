From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update macOS SDK
Date: Fri, 23 Apr 2021 04:11:38 +0000
Message-ID: <101229.c825372105@nixpkgs.nixlore.dev>
In-Reply-To: <101229@nixpkgs.nixlore.dev>
References: <101229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101229#issuecomment-825372105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I would do it but stdenv does currently not build in Darwin which is already a bad starting point.
> 
> @SuperSandro2000 Does https://github.com/NixOS/nixpkgs/pull/107013 address that or are stdenv and bootstrap stdenv two different things, and fixing bootstrap stdenv isn't enough to fix stdenv?

I need to correct myself a bit: it does not build for me but my darwin machine is a bit special and couldn't build it so far for reasons i do not know.

Bootstrapping stdenv is required to build a clean stdenv we can use to build other things. Stdenv can be broken without bootstraping being broken but not the other way around but I do not know if it is broken right now or works.
