From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiotractive: init at 0.5.1
Date: Mon, 14 Jun 2021 18:02:08 +0000
Message-ID: <126328.c860881914@nixpkgs.nixlore.dev>
In-Reply-To: <126328@nixpkgs.nixlore.dev>
References: <126328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126328#issuecomment-860881914
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, I'm not familiar with nixos internals, but does it really install all possible hass dependencies? Sound like a huge overhead

NixOS's Home Assistant module only installs those packages required for the components used in the configuration. Still, the "recipes" for all those packages need to be added to Nixpkgs.
