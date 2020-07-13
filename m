From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch to specialisation does not work
Date: Mon, 13 Jul 2020 14:57:25 +0000
Message-ID: <92999.c657610308@nixpkgs.nixlore.dev>
In-Reply-To: <92999@nixpkgs.nixlore.dev>
References: <92999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92999#issuecomment-657610308
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc please have a look at https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/activation/switch-to-configuration.pl

```
Usage: $0 [switch|boot|test]
switch:       make the configuration the boot default and activate now
boot:         make the configuration the boot default
test:         activate the configuration, but don\'t make it the boot default
dry-activate: show what would be done if this configuration were activated
```

So if this is not ment to work through boots, this would not make sense at all?

I mean, you activate a new configuration using this script and it says that this would activate the configuration on boot.

Also with the switch to specialisation instead of nested clones, I expected that this would include functionality of  #45345 and #23458 which implemented, that you could choose the according configuration at boot time.
