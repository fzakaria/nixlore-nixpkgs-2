From: "kradalby" <kradalby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add headscale module
Date: Fri, 28 Jan 2022 10:24:18 +0000
Message-ID: <157046.c1024079194@nixpkgs.nixlore.dev>
In-Reply-To: <157046@nixpkgs.nixlore.dev>
References: <157046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157046#issuecomment-1024079194
X-GitHub-Login: kradalby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On top of what @pennae said I thought you might consider creating a `settings` option. It would add some flexibility to the module and might allow you to cut down on the number of options you provide.

That would be sensible, specially if we add options quicker to the upstream than to the module, I have tried to look for a good example for that pattern.

Would the `zigbee2mqtt` module be a good example? https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/zigbee2mqtt.nix#L61
