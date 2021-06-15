From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway doesn't run dbus. Slowdowns and errors.
Date: Tue, 15 Jun 2021 17:30:46 +0000
Message-ID: <126970.c861692023@nixpkgs.nixlore.dev>
In-Reply-To: <126970@nixpkgs.nixlore.dev>
References: <126970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126970#issuecomment-861692023
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we should add something like `If you are using an already existing config file, add include /etc/sway/config.d/* to your sway config` to https://github.com/NixOS/nixpkgs/blob/fa0326ce5233f7d592271df52c9d0812bec47b84/nixos/modules/programs/sway.nix#L38
