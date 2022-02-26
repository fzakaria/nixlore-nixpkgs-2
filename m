From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pgadmin4: init
Date: Sat, 26 Feb 2022 11:41:16 +0000
Message-ID: <161521.c1052057596@nixpkgs.nixlore.dev>
In-Reply-To: <161521@nixpkgs.nixlore.dev>
References: <161521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161521#issuecomment-1052057596
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea about the passwordFile. Its a way better option.

> Also the config that I'm talking about is /etc/pgadmin/config_system.py, which contains stuff like the port and oauth2 config, among others, not the config database, which is something different.

Ok, that makes more sense. I don't mind the conversion logic within the module. Putting it in `formats.nix` seems to be a bit overkill..

It still does not solve the problem about the initial password, which gets asked on first run interactively.
