From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3.epiphany frequently crashes in webprocess
Date: Sat, 26 Sep 2020 05:29:56 +0000
Message-ID: <98819.c699430362@nixpkgs.nixlore.dev>
In-Reply-To: <98819@nixpkgs.nixlore.dev>
References: <98819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98819#issuecomment-699430362
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seemed that, at the time of gnome 3.36 it was these bugs that were the issues https://gitlab.gnome.org/GNOME/epiphany/-/issues/1132 https://gitlab.gnome.org/GNOME/epiphany/-/issues/1128 (the bugs in webkitgtk that got reported got commit fixes though). I guess I should try to get a trace, though with https://wiki.gnome.org/Community/GettingInTouch/Bugzilla/GettingTraces and `separateDebugInfo` how exactly do I get all the symbols?
