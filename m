From: "deluan" <deluan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos: added navidrome service
Date: Mon, 06 Jul 2020 13:47:41 +0000
Message-ID: <91366.c654249551@nixpkgs.nixlore.dev>
In-Reply-To: <91366@nixpkgs.nixlore.dev>
References: <91366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91366#issuecomment-654249551
X-GitHub-Login: deluan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I saw that there exist toJSON but not toTOML: NixOS/nix#2967

Hey @aciceri, Navidrome also supports JSON and YML config files, if it makes it easier for you. You just have to pass it as a parameter `--configfile /path/navidrome.json` or set it as an envvar `ND_CONFIGFILE=/path/navidrome.json`
