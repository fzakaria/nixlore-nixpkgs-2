From: "Alexnortung" <Alexnortung@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error building system when adding services.xserver.enable=true
Date: Mon, 30 Aug 2021 19:58:23 +0000
Message-ID: <136224.c908646188@nixpkgs.nixlore.dev>
In-Reply-To: <136224@nixpkgs.nixlore.dev>
References: <136224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136224#issuecomment-908646188
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably more related to NixOS rather than Nixpkgs, so I am not sure the discussion should be here.

However, would you mind sharing your entire `configuration nix`? Since the problem is more likely that xserver is in conflict with some other package or service as I don't believe just having `services.xserver.enable = true` in your configuration file would result in a build error.
