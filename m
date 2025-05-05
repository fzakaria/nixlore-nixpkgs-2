From: "netpleb" <netpleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME renew fails if there is a local DNS server configured as the system resolver
Date: Mon, 05 May 2025 17:51:42 +0000
Message-ID: <106862.c2851853390@nixpkgs.nixlore.dev>
In-Reply-To: <106862@nixpkgs.nixlore.dev>
References: <106862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106862#issuecomment-2851853390
X-GitHub-Login: netpleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems to work!

> and then using it:
> 
> {
>   imports = [
>     acmeBindRaceFixModule
>   ];
> }
> 
> The race and errors are gone that way.


Can you confirm whether this fix still works for you? If so, then it does not seem to be a fix for those of us trying the same thing within a declarative nixos container. Any idea why that might be?
