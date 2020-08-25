From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The option `services.mysql.configFile' defined in `/etc/nixos/configuration.nix' does not exist
Date: Tue, 25 Aug 2020 01:44:21 +0000
Message-ID: <96176.c679453170@nixpkgs.nixlore.dev>
In-Reply-To: <96176@nixpkgs.nixlore.dev>
References: <96176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96176#issuecomment-679453170
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're on 20.03, which doesn't have that option yet as it was only introduced afterwards. Use nixos-unstable instead or cherry-pick https://github.com/NixOS/nixpkgs/pull/81940 to get that option
