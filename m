From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox segfaults immediately when started (if using hardened NixOS profile)
Date: Mon, 14 Sep 2020 00:19:38 +0000
Message-ID: <97898.c691748086@nixpkgs.nixlore.dev>
In-Reply-To: <97898@nixpkgs.nixlore.dev>
References: <97898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97898#issuecomment-691748086
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12:07 13.09.20, Alexander Bakker wrote:
> > And it works just fine for me.
> 
> Are you also on 20.09?

No but I tested the exact same binary in the VM test for firefox 20.09
which both look fine. It could still be some graphics stuff. Are you
able to boot a 20.09 graphicall install CD to verify if it also crashes
on there?

One of those ISOs is available at https://releases.nixos.org/nixos/20.09/nixos-20.09alpha235.e0508c81809/nixos-plasma5-20.09alpha235.e0508c81809-x86_64-linux.iso

> > What kind of environment are you running in?
> Since upgrading to 20.09, this issue appears on both of my machines. One has an Intel 7200U and uses integrated graphics. The other has an AMD 3900X and an RX 590.

I'm also on an 3900X and RX 590. The notebooks, one with a 6th gen Intel
an another with an 8th gen CPU/GPU are also working just fine.
