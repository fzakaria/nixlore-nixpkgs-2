From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudflared: 2022.4.0 -> 2022.4.1 + fix tests for linux
Date: Wed, 13 Apr 2022 08:44:16 +0000
Message-ID: <167419.c1097722058@nixpkgs.nixlore.dev>
In-Reply-To: <167419@nixpkgs.nixlore.dev>
References: <167419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167419#issuecomment-1097722058
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure why the rest run fine on ofborg but tcp-ws_proxy case in particular fails
> 
> https://github.com/cloudflare/cloudflared/blob/master/proxy/proxy_test.go#L481-L643
> 
> I guess first thing would be to rebase this on 2022.4.1 and see if the issue persists.
> 
> Maybe it's a threading thing and the destination address is busy? shrug

Rebased to 2022.4.1. Tests pass for me on my host.
