From: "ataylor-us" <ataylor-us@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mounting NFS volumes stopped working
Date: Fri, 22 Sep 2023 05:07:11 +0000
Message-ID: <255803.c1730807775@nixpkgs.nixlore.dev>
In-Reply-To: <255803@nixpkgs.nixlore.dev>
References: <255803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255803#issuecomment-1730807775
X-GitHub-Login: ataylor-us
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am guessing it will be fixed in upstream soonish, will it be fixed in NixOS like the gentoo folks did?
> 
> For now, I have confirmed the above patch works on my configuration: [nevivurn/nixos-config@97b957e](https://github.com/nevivurn/nixos-config/commit/97b957e3b27f20c35fbcdf9dbd83ba13364bd1ac)

This patch works great!  This issue still appears in `6.1.54`, but the patch still seems to works if applied to that version.
