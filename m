From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: applied rfc42 and added some additional options
Date: Wed, 17 May 2023 14:06:00 +0000
Message-ID: <226088.c1551463459@nixpkgs.nixlore.dev>
In-Reply-To: <226088@nixpkgs.nixlore.dev>
References: <226088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226088#issuecomment-1551463459
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this be some kind of an attribute name collision with nixpkgs module system? `settings.gui.bar = "baz"` or `settings.foo.bar = "baz"` works fine, only `settings.options.bar = "baz"` breaks. Or maybe it's something with `toJSON`?
