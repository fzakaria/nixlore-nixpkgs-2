From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable `config.strictDepsByDefault = true` by default
Date: Tue, 21 Jun 2022 17:45:06 +0000
Message-ID: <178468.c1162084963@nixpkgs.nixlore.dev>
In-Reply-To: <178468@nixpkgs.nixlore.dev>
References: <178468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178468#issuecomment-1162084963
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Piling on the packages known to break with `config.strictDepsByDefault = true`:

- [ ] Haskell packages using `testHaskellDepends = [ hspec ];` *without* `testToolDepends = [ hspec-discover ];`
- [ ] all of Flutter
- [ ] dotnet stage0 vmr
- [ ] many qmake-based packages (e.g. qtsvg)
- [ ] haxe (and likely more dune-based packages)
- [ ] mutter46, mutter, gnome-shell, elementary-session-settings
- [ ] zabbix
- [ ] the-legend-of-edgar
- [ ] lightdm
