From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/syncthing: turn into RFC42 style settings
Date: Tue, 06 Jun 2023 15:59:36 +0000
Message-ID: <233386.c1579041236@nixpkgs.nixlore.dev>
In-Reply-To: <233386@nixpkgs.nixlore.dev>
References: <233386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233386#issuecomment-1579041236
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(`isDefined` wouldn't work anyway, as @Lassulus points out, so we would have to use something like `options.services.syncthing.settings.highestPrio > (mkOptionDefault {}).priority`, but I imagine your concerns apply all the same?)
