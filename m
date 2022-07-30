From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.bulky: 1.9 -> 2.4
Date: Sat, 30 Jul 2022 16:00:57 +0000
Message-ID: <183975.c1200242881@nixpkgs.nixlore.dev>
In-Reply-To: <183975@nixpkgs.nixlore.dev>
References: <183975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183975#issuecomment-1200242881
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this does not start, but this is not regression.
```
Traceback (most recent call last):
  File "/nix/store/13h3qpx0jbcdwnvbyrqsj42wny82gczy-bulky-2.4/bin/.bulky-wrapped", line 17, in <module>
    gi.require_version("Gtk", "3.0")
  File "/nix/store/m6cvk5vr5r62rxh4fnksaxaqp12dipzq-python3-3.10.5-env/lib/python3.10/site-packages/gi/__init__.py", line 126, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gtk not available
```
I have some fixes in my mass update PR, but if nobody have the interest of review that PR, I will probably just force push this PR and merge this since there are no other reasons to block this.
