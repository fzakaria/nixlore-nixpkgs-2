From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adjusting screen brightness in the elementary greeter does not work
Date: Sun, 11 Oct 2020 03:33:28 +0000
Message-ID: <100119.c706644356@nixpkgs.nixlore.dev>
In-Reply-To: <100119@nixpkgs.nixlore.dev>
References: <100119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100119#issuecomment-706644356
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That said, I am trying to figure out _what_ the `SHELL` variable is set to in the context of the greeter, but I am having trouble with that, since a) Vala is something completely new to me; b) looks like this is all handled by the GNOME Settings Daemon and the greeter just makes a DBus call to it, so I am having trouble figuring out how Polkit gets involved at all.
