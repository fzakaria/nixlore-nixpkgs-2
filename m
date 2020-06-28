From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/smartd: add option for notifiction email sender
Date: Sun, 28 Jun 2020 10:26:06 +0000
Message-ID: <91432.c650730653@nixpkgs.nixlore.dev>
In-Reply-To: <91432@nixpkgs.nixlore.dev>
References: <91432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91432#issuecomment-650730653
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes! It's probably documented somewhere but I don't know where. You can just place this module anywhere and import it like `imports = [ ./modules/smartd.nix ];`. This would not work because all options defined in the nixos module will conflict with your options here. You can fix that by disabling the module from nixos using `disabledModules = [ "services/monitoring/smartd.nix" ];`
