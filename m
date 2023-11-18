From: "SamuelH98" <SamuelH98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Sat, 18 Nov 2023 04:19:59 +0000
Message-ID: <247766.c1817367748@nixpkgs.nixlore.dev>
In-Reply-To: <247766@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1817367748
X-GitHub-Login: SamuelH98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/93gc2brawcyw1rjxag846yzgdw1kjd6b-libxml++-3.0.1.drv' failed with exit code 2;
       last 10 log lines:
       >       |   ^~~~~~~~~~~~~~~~~~~
       > document.cc: In member function 'Glib::ustring xmlpp::Document::do_write_to_string(const Glib::ustring&, bool)':
       > document.cc:377:3: error: 'xmlIndentTreeOutput' was not declared in this scope
       >   377 |   xmlIndentTreeOutput = format?1:0;
       >       |   ^~~~~~~~~~~~~~~~~~~
       > make[2]: *** [Makefile:723: document.lo] Error 1
       > make[2]: Leaving directory '/build/libxml++-3.0.1/libxml++'
       > make[1]: *** [Makefile:582: all-recursive] Error 1
       > make[1]: Leaving directory '/build/libxml++-3.0.1'
       > make: *** [Makefile:457: all] Error 2
       For full logs, run 'nix log /nix/store/93gc2brawcyw1rjxag846yzgdw1kjd6b-libxml++-3.0.1.drv'.
``` 
new error I don't think this is related to concurrent builds this time.
