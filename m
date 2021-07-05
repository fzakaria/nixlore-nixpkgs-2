From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add upgradeFrom option to upgrade from an old postgresql version
Date: Mon, 05 Jul 2021 11:22:37 +0000
Message-ID: <129285.c874035722@nixpkgs.nixlore.dev>
In-Reply-To: <129285@nixpkgs.nixlore.dev>
References: <129285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129285#issuecomment-874035722
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing also worth mentioning might be postgresql plugins. The module exposes an `extraPlugins` option, but the plugins are only [applied](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/databases/postgresql.nix#L9) to the regular package, but not the second package you propose.
