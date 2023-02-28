From: "mplanchard" <mplanchard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 41 starts in X11 by default
Date: Tue, 28 Feb 2023 18:52:34 +0000
Message-ID: <142882.c1448693769@nixpkgs.nixlore.dev>
In-Reply-To: <142882@nixpkgs.nixlore.dev>
References: <142882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142882#issuecomment-1448693769
X-GitHub-Login: mplanchard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just adding in case anyone else lands here from a search engine.

I had a similar problem to this after switching to gnome from KDE on NixOS 22.11, where the "Gnome" session would boot into X11 rather than Wayland, persisting across reboots. 

The following resolved the issue for me:
- Log out or restart
- Select "Gnome on Xorg" and log back in
- Log out again
- Select "Gnome" and log in again
