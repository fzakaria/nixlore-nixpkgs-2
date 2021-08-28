From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: 1.1.1k -> 1.1.1l
Date: Sat, 28 Aug 2021 10:12:04 +0000
Message-ID: <135611.c907605088@nixpkgs.nixlore.dev>
In-Reply-To: <135611@nixpkgs.nixlore.dev>
References: <135611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135611#issuecomment-907605088
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Because we agreed it was bad enough that we didn't want to wait through a staging cycle, master was chosen deliberately.
> 
> Is this something new? I can't see a precedent for this procedure
> https://github.com/NixOS/nixpkgs/pulls?page=1&q=is%3Apr+base%3Amaster+is%3Aclosed+label%3A%2210.rebuild-linux%3A+5001%2B%22
>  stdenv rebuilds are slow, so putting them onto master should be justified

https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+base%3Amaster+is%3Aclosed+label%3A%2210.rebuild-linux%3A+5001%2B%22+label%3A%221.severity%3A+security%22
Your link with more filtering shows a few previous cases, the systemd one is probably the most recent.
