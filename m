From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 0.3.34 -> 0.3.35
Date: Sun, 12 Sep 2021 15:10:44 +0000
Message-ID: <137533.c917654636@nixpkgs.nixlore.dev>
In-Reply-To: <137533@nixpkgs.nixlore.dev>
References: <137533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137533#issuecomment-917654636
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Bluetooth codecs are now compiled into sperate plugins which are dynamically loaded. This makes it possible to change the plugin implementation or ship plugins separately without having to recompile the bluetooth module.
> 
> Can someone verify that it uses a correct directory (since the package has multiple outputs).

They are in the `pipewire.lib` output, under `lib/spa-0.2/bluez5` just like the main bluez5 plugin.

> Also, what about the manpage generation?

I don't think that was ever discussed? Which output do they even belong to?

FWIW the HTML docs *are* currently generated into the doc output.
