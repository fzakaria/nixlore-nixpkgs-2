From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: fix steamwebhelper
Date: Sat, 11 Sep 2021 12:21:15 +0000
Message-ID: <137307.c917398295@nixpkgs.nixlore.dev>
In-Reply-To: <137307@nixpkgs.nixlore.dev>
References: <137307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137307#issuecomment-917398295
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Screeps Arena (a demo version of the same thing?) is less broken with the additional dependencies.

Just removing pango results in a failure to launch with `<...>/Steam/steamapps/common/Screeps Arena/arena: symbol lookup error: /lib64/libgtk-3.so.0: undefined symbol: pango_attr_foreground_alpha_new`
Adding all three allows the game to launch and hit some other error along the lines of https://github.com/ValveSoftware/steam-for-linux/issues/5089 so I'm not digging further.
