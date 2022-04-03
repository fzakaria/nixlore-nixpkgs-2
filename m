From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XEmbed tray icons on MATE became broken
Date: Sun, 03 Apr 2022 16:24:33 +0000
Message-ID: <122053.c1086901588@nixpkgs.nixlore.dev>
In-Reply-To: <122053@nixpkgs.nixlore.dev>
References: <122053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122053#issuecomment-1086901588
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

default icons are icons enabled by default (the ones that broken). I said _built-in applets_, not _built-in icons_. It's the applets provided out-of-the-box by MATE, can be added by 'Add to panel' in the panel's context menu. For Ayatana indicators, I patched multiple packages in nixpkgs and wrote multiple additional derivations.
https://github.com/ilya-fedin/nur-repository/blob/master/overlays/indicator/default.nix
https://github.com/ilya-fedin/nur-repository/blob/master/pkgs/ayatana-indicator-keyboard/default.nix
https://github.com/ilya-fedin/nur-repository/blob/master/pkgs/ayatana-indicator-power/default.nix
https://github.com/ilya-fedin/nur-repository/blob/master/pkgs/libayatana-common/default.nix
https://github.com/ilya-fedin/nur-repository/blob/master/pkgs/cmake-extras/default.nix
https://github.com/ilya-fedin/nixos-configuration/blob/master/configuration.nix#L204-L205
https://github.com/ilya-fedin/nixos-configuration/blob/master/configuration.nix#L232-L235
https://github.com/ilya-fedin/nixos-configuration/blob/master/configuration.nix#L250-L258
https://github.com/ilya-fedin/nixos-configuration/blob/master/configuration.nix#L372
