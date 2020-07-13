From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch to specialisation does not work
Date: Mon, 13 Jul 2020 15:55:56 +0000
Message-ID: <92999.c657643085@nixpkgs.nixlore.dev>
In-Reply-To: <92999@nixpkgs.nixlore.dev>
References: <92999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92999#issuecomment-657643085
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure, it is possible -- but unlikely. That switch-to-configuration output is the same script used for every nixos-rebuild switch, with or without specialisation. Maybe you could try rolling back to before #81848 and trying to have it affect your boot-time system, like you've tried? Do you use grub, and if you use grub, does your additional specialisations appear in your bootloader?
