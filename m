From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unifi: add deprecation warning for openPorts
Date: Sun, 12 Dec 2021 22:24:26 +0000
Message-ID: <150248.r829677249@nixpkgs.nixlore.dev>
In-Reply-To: <150248@nixpkgs.nixlore.dev>
References: <150248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150248#pullrequestreview-829677249
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we already change the name of the option, why not just add openFirewall as a new option, deprecate the openPorts option and add some assertion that openPorts and openFirewall must be consistent? The assertion could then provide context for the change in default behaviour, e.g. `You probably didn't set this explicitly, but the default changed.`.

This way we don't have to force new users to explicitly set openFirewall = false.
