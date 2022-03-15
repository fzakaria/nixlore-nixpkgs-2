From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powerdns: 4.3.1 -> 4.6.1
Date: Tue, 15 Mar 2022 02:18:32 +0000
Message-ID: <164116.c1067491172@nixpkgs.nixlore.dev>
In-Reply-To: <164116@nixpkgs.nixlore.dev>
References: <164116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164116#issuecomment-1067491172
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Assuming you're a powerdns user, you might also be interested in #157328
> 
> I'm not, otherwise I'd probably have tried to dedicate some time to it, but IMO powerdns should probably be updated in nixpkgs.

Turns out that the test failure was just caused by some bad cache, cache invalidation is really hard it seems.
