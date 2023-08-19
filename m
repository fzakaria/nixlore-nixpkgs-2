From: "saikatdas0790" <saikatdas0790@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bottles: Doesn't complete setup when installed
Date: Sat, 19 Aug 2023 13:32:35 +0000
Message-ID: <250159.c1684944652@nixpkgs.nixlore.dev>
In-Reply-To: <250159@nixpkgs.nixlore.dev>
References: <250159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250159#issuecomment-1684944652
X-GitHub-Login: saikatdas0790
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSamus Okay, I think it might be on the Bottles devs.

Quite a few people complaining about it

https://github.com/bottlesdevs/Bottles/issues/2421

I believe they might be using Cloudflare to act as a CDN for some of their config and runtime files and it might be rejecting requests from certain networks/countries.

That is what might be causing this..
