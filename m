From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE partition manager does not work
Date: Mon, 30 Jan 2023 17:28:42 +0000
Message-ID: <196280.c1409029015@nixpkgs.nixlore.dev>
In-Reply-To: <196280@nixpkgs.nixlore.dev>
References: <196280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196280#issuecomment-1409029015
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applying `programs.partition-manager.enable = true` to my `configuration.nix` allowed the `partitionmanager` to complete it's startup and show devices.

Not sure this should be closed though; end user expectation is if a package installs it's going to work; at a minimum there should be a warning or something that tells me additional manual configuration will be required.   Silently failing and have to google for this issue to know why isn't really cool.
