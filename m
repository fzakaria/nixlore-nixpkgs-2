From: "hyphenrf" <hyphenrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 42: gnome-online-accounts fails to load any webkit view after upgrade
Date: Mon, 18 Apr 2022 18:46:46 +0000
Message-ID: <169201.c1101652953@nixpkgs.nixlore.dev>
In-Reply-To: <169201@nixpkgs.nixlore.dev>
References: <169201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169201#issuecomment-1101652953
X-GitHub-Login: hyphenrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here's the [strace.log](https://github.com/NixOS/nixpkgs/files/8507435/strace.log) in case you're interested in it
and you're right! the workaround did work.. but only momentarily. As soon as I tried logging in by typing-in my email, I got these:
```
GStreamer element autoaudiosink not found. Please install it

(WebKitWebProcess:2): GLib-GObject-WARNING **: 20:43:51.663: invalid (NULL) pointer instance

(WebKitWebProcess:2): GLib-GObject-CRITICAL **: 20:43:51.663: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed
```
I guess this is to be expected with the hacky way we reached this point. So I don't think it counts towards the bug.
