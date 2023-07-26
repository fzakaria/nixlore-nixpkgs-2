From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qt: set QT_PLUGIN_PATH and QML2_IMPORT_PATH when enabled
Date: Wed, 26 Jul 2023 18:10:56 +0000
Message-ID: <211003.c1652277619@nixpkgs.nixlore.dev>
In-Reply-To: <211003@nixpkgs.nixlore.dev>
References: <211003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211003#issuecomment-1652277619
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if this should be added even when `qt.enable` is false? Adding qt6 plugins to my environment should make them work, similarly to [qt{4,5}](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/environment.nix#L41) and [GTK{2,3,4}](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/environment.nix#L43).

My usecase is adding qt6 plugins (e.g. https://github.com/NixOS/nixpkgs/pull/245571) to my home-manager config (using `qt.*` options), while my NixOS configuration does not have anything qt related enabled.
