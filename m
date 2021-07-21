From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] moonraker: init at unstable-2021-07-18, nixos/moonraker: init
Date: Wed, 21 Jul 2021 02:34:57 +0000
Message-ID: <130617.c883839400@nixpkgs.nixlore.dev>
In-Reply-To: <130617@nixpkgs.nixlore.dev>
References: <130617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130617#issuecomment-883839400
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did a quick pass, are you planning on adding a module for fluidd, or instructions on setting it up with moonraker somewhere?

I'm not sure if there's any value in a NixOS module for fluidd, since it's a static webapp that can be set as the value for `locations."/".root`. People may want to set other configurations in the virtualHost (`useACMEHost`, etc.), and keeping one single line of the configuration in a separate module might confuse them. It can also be used on https://app.fluidd.xyz if the user does not want to self-host.

That being said, some instructions on using it would be nice. It will probably be somewhere in the wiki.
