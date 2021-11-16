From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/agate: init
Date: Tue, 16 Nov 2021 19:30:26 +0000
Message-ID: <141650.c970609314@nixpkgs.nixlore.dev>
In-Reply-To: <141650@nixpkgs.nixlore.dev>
References: <141650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141650#issuecomment-970609314
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would like to test nixos/agate module on my server, but I have no idea how to add this PR as overlay, anybody know?

Pretty sure you can copy `./services/web-servers/agate.nix` next to your configuration and add it to your `imports = [ ./blah.nix ./agate.nix ];`

Then you can start doing things like `services.agate.enable = true;`
