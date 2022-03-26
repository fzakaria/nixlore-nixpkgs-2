From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove Python2 dependencies from nixos/gnome
Date: Sat, 26 Mar 2022 20:25:01 +0000
Message-ID: <165868.c1079768707@nixpkgs.nixlore.dev>
In-Reply-To: <165868@nixpkgs.nixlore.dev>
References: <165868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165868#issuecomment-1079768707
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pretty sure Polari will not work without TelepathyLogger.

Would it then be preferable to not introduce the new `logging` `nixos/telepathy` option and instead remove the enable-ment of telepathy on `nixos/gnome`?
