From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qscintilla: cleanup
Date: Thu, 06 Jan 2022 17:39:30 +0000
Message-ID: <153744.c1006778521@nixpkgs.nixlore.dev>
In-Reply-To: <153744@nixpkgs.nixlore.dev>
References: <153744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153744#issuecomment-1006778521
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discovered more errors in `pkgs/development/python-modules/qscintilla-qt4/default.nix` - we need to use `qscintilla-qt4`, not `qscintilla`. Also `python3Packages.qscintilla-qt4` builds just fine with Python3 so I removed `isPy3k` from `disabled`.
