From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bluetooth: add option for experimental settings
Date: Wed, 22 Mar 2023 19:25:10 +0000
Message-ID: <216256.c1480135424@nixpkgs.nixlore.dev>
In-Reply-To: <216256@nixpkgs.nixlore.dev>
References: <216256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216256#issuecomment-1480135424
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your change, apologies for the delay.

> ###### Description of changes
> `bluetoothd` uses the flag `-E` or `--experimental` to enable experimental interfaces.
> 
> Unknown:
> 
> * Does this require a package built with experimental flags? (`bluez5-experimental`)

Probably.

> * If so, should we change the default package if this configuration option is `true`?

If so, yes.
