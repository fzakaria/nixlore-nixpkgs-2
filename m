From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking GNOME 3.38 update in September
Date: Mon, 14 Sep 2020 21:01:34 +0000
Message-ID: <95248.c692312105@nixpkgs.nixlore.dev>
In-Reply-To: <95248@nixpkgs.nixlore.dev>
References: <95248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95248#issuecomment-692312105
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, not sure what's up with GDM, though 3.38 is released now, which fixes an issue (https://gitlab.gnome.org/GNOME/gdm/-/issues/555), that could be related. Else it might be worth checking setting `initial-vt=1` fixes the problem.

There's a typo (missing `@`) in a gnome-session patch, so that might be causing some issues (potentially for both GDM and the session):
https://github.com/NixOS/nixpkgs/blob/b46981417ed816104b4633426924ecf39078c83a/pkgs/desktops/gnome-3/core/gnome-session/fix-paths.patch#L39
