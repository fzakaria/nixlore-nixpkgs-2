From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome-shell/rt-scheduler: Failed to set RT scheduler: Operation not permitted
Date: Thu, 18 Aug 2022 17:20:07 +0000
Message-ID: <187296.c1219742244@nixpkgs.nixlore.dev>
In-Reply-To: <187296@nixpkgs.nixlore.dev>
References: <187296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187296#issuecomment-1219742244
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try recording the D-Bus traffic with Bustle and seeing where the “Operation not permitted” comes from.

It's my first time trying, I ran `bustle-pcap -y sys.log` from a root TTY while my session was closed and then logged in.
Here's the result: https://paulg.fr/sys.log
Looks like the error is in there, but I don't know what to look for exactly.

> The ibus-daemon error is unrelated and not an issue since IBus is launched by `org.freedesktop.IBus.session.GNOME.service` systemd service (though there are some issues on 22.05 that were resolved by #176881).

Ok!

> By the way, WORLDofPEACE is no [longer with the project](https://discourse.nixos.org/t/walking-away-from-the-project/12320).

Oh ok, thanks for the link, I read the post..
