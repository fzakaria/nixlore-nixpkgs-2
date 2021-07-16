From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pantheon.elementary-files: 4.5.0 -> 6.0.0
Date: Fri, 16 Jul 2021 18:24:09 +0000
Message-ID: <130368.c881635290@nixpkgs.nixlore.dev>
In-Reply-To: <130368@nixpkgs.nixlore.dev>
References: <130368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130368#issuecomment-881635290
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing that we should probably do, in line with the changes, is add `elementary-files` to `xdg.portal.extraPortals` option in the module so that the file chooser works in Flatpak apps too.

https://github.com/NixOS/nixpkgs/blob/7dbc17410ce990c61d5a7a498380f80cddcc4f39/nixos/modules/services/x11/desktop-managers/pantheon.nix#L227
