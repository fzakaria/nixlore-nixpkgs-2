From: "ventosus" <ventosus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-music-kontrollers: init
Date: Fri, 18 Mar 2022 08:53:05 +0000
Message-ID: <106822.c1072204215@nixpkgs.nixlore.dev>
In-Reply-To: <106822@nixpkgs.nixlore.dev>
References: <106822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106822#issuecomment-1072204215
X-GitHub-Login: ventosus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I removed gtk2 because hardly any plugins use it and I removed qt4 in favor of qt5.

I'd argue in the other direction, there are hardly any Gtk3 Uis but loads of Gtk2, but well, I'm not running NixOS ;-)

    $ grep -l GtkUI $( find /usr/lib/lv2 -name '*.ttl' 2>/dev/null ) 2>/dev/null | wc -l
    83
    $ grep -l Gtk3UI $( find /usr/lib/lv2 -name '*.ttl' 2>/dev/null ) 2>/dev/null | wc -l
    2
