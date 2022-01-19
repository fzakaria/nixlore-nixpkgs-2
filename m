From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnome2.vte: drop with all reverse dependencies
Date: Wed, 19 Jan 2022 12:28:49 +0000
Message-ID: <155048.c1016420209@nixpkgs.nixlore.dev>
In-Reply-To: <155048@nixpkgs.nixlore.dev>
References: <155048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155048#issuecomment-1016420209
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

evilvte: 
```
s/depening/depending/
s/pythn2Packages.pygtk/python2Packages.pygtk/
```

Indeed, you could just use the same message on gnome2.vte and evilvte: `Depends on pygtk, which will be dropped along Python 2.`
