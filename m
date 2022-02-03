From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/misc/wordlist: init
Date: Thu, 03 Feb 2022 20:14:11 +0000
Message-ID: <158034.c1029361553@nixpkgs.nixlore.dev>
In-Reply-To: <158034@nixpkgs.nixlore.dev>
References: <158034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158034#issuecomment-1029361553
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notes:

I have not tested this as part of nixpkgs, I have only tested this file as an included module in my system flake.  It seems to work, but also seems to require a fresh login.

I have no idea where this module should go, so I threw it in misc/.  I didn't think it belonged in either programs or services, because it is neither a program nor a service.

This is my first nixos module, please let me know if I did anything outrageously wrong and I'll correct it.
