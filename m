From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/syncthing: turn into RFC42 style settings
Date: Fri, 26 May 2023 12:00:49 +0000
Message-ID: <233386.c1564284892@nixpkgs.nixlore.dev>
In-Reply-To: <233386@nixpkgs.nixlore.dev>
References: <233386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233386#issuecomment-1564284892
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want this to go anywhere, please bring this PR down to the bare minimum needed to support arbitrary settings. A couple `freeformType`s should do, we can think about reorganising the module and when exactly `syncthing-init` should be enabled later.

`converge (filterAttrsRecursive ...` is an abomination and I'm a bit worried that everyone seems fine with it.
