From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: split in multiple systemd services and harden them
Date: Sun, 20 Feb 2022 08:14:39 +0000
Message-ID: <98455.c1046185642@nixpkgs.nixlore.dev>
In-Reply-To: <98455@nixpkgs.nixlore.dev>
References: <98455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98455#issuecomment-1046185642
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phryneas , note that you would usually reach `serviceConfig` through something like `config.systemd.services.${serviceName}.serviceConfig` but because in the case of `syncoid.service` many `systemd` services are generated this convenient option enables to easily set common settings for all those `systemd` services.
