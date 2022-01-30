From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing library - libQt5Xml.so.5
Date: Sun, 30 Jan 2022 10:04:37 +0000
Message-ID: <157183.c1025109277@nixpkgs.nixlore.dev>
In-Reply-To: <157183@nixpkgs.nixlore.dev>
References: <157183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157183#issuecomment-1025109277
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think using Steam's FHS wrapper will automagically include all your imperatively-installed packages, it has a fixed list of packages. You'll have to override the steam derivation and add `qtbase` to its `extraPkgs` if you want to stick with `steam-run`ning the application, or write a proper package for it.
