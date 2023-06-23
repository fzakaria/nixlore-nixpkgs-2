From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_'=C3=A7'_character_does_not_work_anymore_on_"US,_intl.,_wit?= =?utf-8?q?h_dead_keys"_keyboard_layout?=
Date: Fri, 23 Jun 2023 17:05:44 +0000
Message-ID: <239415.c1604565330@nixpkgs.nixlore.dev>
In-Reply-To: <239415@nixpkgs.nixlore.dev>
References: <239415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239415#issuecomment-1604565330
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @vitormmatos,
I've had to move your issue because this kind of thing is implemented here in the nixpkgs repo, in `nixos/modules`. Indeed the structure is quite different, as we generate our configuration from our own options that you can set in `configuration.nix`.
The NixOS manual has [a section about configuring keyboard layouts](https://nixos.org/manual/nixos/stable/index.html#custom-xkb-layouts), which might be helpful in your case.
