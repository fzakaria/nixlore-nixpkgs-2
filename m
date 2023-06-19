From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/librenms: init at 23.9.1
Date: Mon, 19 Jun 2023 10:46:40 +0000
Message-ID: <233991.c1596954649@nixpkgs.nixlore.dev>
In-Reply-To: <233991@nixpkgs.nixlore.dev>
References: <233991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233991#issuecomment-1596954649
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactored config to [RFC0042](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) style.

And to the build-time config-checking: as far as I know, LibreNMS does not provide a cli-tool for config-validation so I don't think that's possible.
