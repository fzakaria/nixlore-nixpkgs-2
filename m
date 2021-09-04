From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-notifyd is not started by dbus
Date: Sat, 04 Sep 2021 16:01:58 +0000
Message-ID: <106494.c912996901@nixpkgs.nixlore.dev>
In-Reply-To: <106494@nixpkgs.nixlore.dev>
References: <106494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106494#issuecomment-912996901
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following configure option is available:
```
--enable-dbus-start-daemon
                          Start daemon via DBus instead of regular session
                          autostart. (default=no)
```
We can try to enable it and see if it works for you.

Note that the default (autostart session) works for me with the default NixOS configuration for Xfce.
