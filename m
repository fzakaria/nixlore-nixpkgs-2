From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mysql: replace initialDatabases, ensureDatabases, and ensureUsers options with activationScripts option
Date: Mon, 21 Dec 2020 21:16:41 +0000
Message-ID: <107342.r556654138@nixpkgs.nixlore.dev>
In-Reply-To: <107342@nixpkgs.nixlore.dev>
References: <107342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107342#pullrequestreview-556654138
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still have very mixed feelings about this, since this crams everything into one single unit running in a specific execution environment and also makes ordering way less flexible than with separate systemd service units.

However since I'm not using either the `ensure*` options nor this mechanism, I'm not having a particularly strong opinion on this.
