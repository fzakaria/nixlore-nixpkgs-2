From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calibre - invalid style override 'kvantum'
Date: Fri, 14 Jul 2023 08:57:20 +0000
Message-ID: <243329.c1635534087@nixpkgs.nixlore.dev>
In-Reply-To: <243329@nixpkgs.nixlore.dev>
References: <243329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243329#issuecomment-1635534087
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*How* did you install `qtstyleplugin-kvantum`? 

You might need to make sure it's installed in `environment.systemPackages` to properly link the Qt plugin directories.

Relevant code (`qt.enable = true;`):

https://github.com/NixOS/nixpkgs/blob/712d6cf98e420943f14bf112d1ba450c21a4c500/nixos/modules/config/qt.nix#L110-L115
