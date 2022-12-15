From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Thu, 15 Dec 2022 00:42:04 +0000
Message-ID: <201859.c1352408535@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1352408535
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I suggest we merge #206130 first and then rebase this one. The former is backportable.
> 
> I think it was pretty clear from the previous discussions that we are not going to backport neither of those changes to the current releases.

Alright, I guess we'll wait until an actual RCE vulnerability is discovered. Then we'll hopefully mark it insecure as long as there's no patch.
