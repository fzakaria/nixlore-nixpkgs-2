From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: support dbus-broker
Date: Sat, 05 Nov 2022 20:12:42 +0000
Message-ID: <122547.c1304633319@nixpkgs.nixlore.dev>
In-Reply-To: <122547@nixpkgs.nixlore.dev>
References: <122547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122547#issuecomment-1304633319
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, maybe I misstated it above. Its not so much about `X-Restart-Triggers`, but rather about what happens when the `switch-to-configuration` logic decides that `dbus-broker` should be restarted.

ahh gotcha!

> This makes me think, we probably should set `reloadIfChanged` on the `dbus` unit, even when using the `broker` implementation..

Agreed then, that sounds reasonable
