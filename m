From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty leaks packages into system environment
Date: Mon, 09 May 2022 00:31:52 +0000
Message-ID: <171972.c1120519907@nixpkgs.nixlore.dev>
In-Reply-To: <171972@nixpkgs.nixlore.dev>
References: <171972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171972#issuecomment-1120519907
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > (Or it would have to run the child processes from a different, unwrapped process using some kind of systemd magic like GNOME Terminal does.)
> 
> I may look into how the GNOME Terminal does this, since this seems like an overall cleaner option.

I might have misremembered how it worked. There was some [environment weirdness](https://gitlab.gnome.org/GNOME/gnome-terminal/-/issues/303) in the past but it does not seem to use [systemd-run](https://www.freedesktop.org/software/systemd/man/systemd-run.html) I was thinking of.
