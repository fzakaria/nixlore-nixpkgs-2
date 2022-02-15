From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add dataFolder option to vaultwarden service
Date: Tue, 15 Feb 2022 11:59:05 +0000
Message-ID: <159973.c1040188580@nixpkgs.nixlore.dev>
In-Reply-To: <159973@nixpkgs.nixlore.dev>
References: <159973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159973#issuecomment-1040188580
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Additional to the suggested change bellow you should wrap the `StateDirectory` directive in a `mkIf (cfg.dataDir == "/var/lib/vaultwarden")` condition so you aren't creating a directory for no reason.

I wrapped it the same way it is done in https://github.com/NixOS/nixpkgs/blob/79fdbeb25a17d6d872f532686954948ada41cda0/nixos/modules/services/web-servers/caddy/default.nix#L308. Please check if that is correct, I wasn't 100% sure how this works exactly.
