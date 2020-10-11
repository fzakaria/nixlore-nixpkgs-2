From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Sun, 11 Oct 2020 13:09:17 +0000
Message-ID: <98316.c706702549@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-706702549
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder how much bigger that would make gtk3 in terms of closure size? TBH I would've preferred using DBus API like Tracker 2

Will need to measure.

> > Then, gnome-screenshot made X11 dependency optional, should we remove it? https://gitlab.gnome.org/GNOME/gnome-screenshot/-/merge_requests/27
> 
> I would guess that would make the program non functional in X? I think because we still have the xorg session, and there could be users outside of gnome it would be best to not disable it. Probably just future planning.

It is supposed to use GNOME Shell API. It would only make it non-functional outside of GNOME Shell. Not sure if we support that.
