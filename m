From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] picom-allusive: init for 0.3.1
Date: Mon, 02 Oct 2023 03:26:27 +0000
Message-ID: <257979.c1742352643@nixpkgs.nixlore.dev>
In-Reply-To: <257979@nixpkgs.nixlore.dev>
References: <257979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257979#issuecomment-1742352643
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > LGTM
> > > 
> > > 
> > > Not sure what that means but thanks for the approval! How long does it typically take before the package will be available @cafkafk?
> > 
> > 
> > depends, but before anything happens someone with write has to approve this. But even when it's merged, it does take a little time to get into nixpkgs-unstable
> 
> Ah ok, thanks for letting me know.
> 
> I am having a issue at the moment with picom that it is not finding the config file at `~/.config/picom.conf` and `~/.config/picom/picom.conf`. I tested this on both my package and the base picom package on NixOS.
> 
> When using `picom.settings = buildins.readFile /home/allusive/.config/picom.conf`. It finds the file but says that there is a error with the variables or something which can't be correct considering this config works fine on my other system.

This probably isn't the space for debugging your picom fork sorry
