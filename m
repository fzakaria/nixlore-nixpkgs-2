From: "WerWolv" <WerWolv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex: init at 1.19.3
Date: Wed, 10 Aug 2022 06:18:17 +0000
Message-ID: <184488.c1210211055@nixpkgs.nixlore.dev>
In-Reply-To: <184488@nixpkgs.nixlore.dev>
References: <184488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184488#issuecomment-1210211055
X-GitHub-Login: WerWolv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg We already added this to make bundling ImHex for Fedora easier. As far as I know it came with v1.20.0 so the nix package here needs to be updated first. 
After that you can simply set the `IMHEX_PLUGINS_IN_SHARE` cmake option and it should put and load all plugins in `share/imhex/plugins` :)
