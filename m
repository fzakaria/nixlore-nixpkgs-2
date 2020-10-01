From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Remove references from emacs.pdmp
Date: Thu, 01 Oct 2020 11:42:36 +0000
Message-ID: <99239.c702077453@nixpkgs.nixlore.dev>
In-Reply-To: <99239@nixpkgs.nixlore.dev>
References: <99239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99239#issuecomment-702077453
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it only affects running Emacs in daemon mode as a systemd unit

And to add to this, it's only relevant for socket activation, which the NixOS service doesn't use.
But as you say, emacs depends on dbus anyway so it's probably not worth the extra effort, and it would be pretty nice to switch the emacs service over to use socket activation.
