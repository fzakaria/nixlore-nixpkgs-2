From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE "Switch User" menu item and lock screen button no longer present after systemd 246 update
Date: Fri, 25 Sep 2020 00:41:11 +0000
Message-ID: <98141.c698658687@nixpkgs.nixlore.dev>
In-Reply-To: <98141@nixpkgs.nixlore.dev>
References: <98141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98141#issuecomment-698658687
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A new patch was posted at invent.kde.org today.  It doesn't apply cleanly, so I took a guess at how to back-port it:

https://github.com/jerith666/nixpkgs/commit/e67650f0ce0

Now plasma-shell dumps core as soon as I hover the mouse over the "Leave" menu.  :-(
