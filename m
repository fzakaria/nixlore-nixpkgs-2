From: "plfaucher" <plfaucher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: undocumented: Mailspring requires `gnome-keyring.enable = true;`
Date: Wed, 04 Nov 2020 16:08:34 +0000
Message-ID: <102637.c721823199@nixpkgs.nixlore.dev>
In-Reply-To: <102637@nixpkgs.nixlore.dev>
References: <102637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102637#issuecomment-721823199
X-GitHub-Login: plfaucher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For testing sake, I've put `services.gnome3.gnome-keyring.enable = true;` in my nix configuration and mailspring does work. I still think however that this should be a temporary workaround, and/or at the very least the package should mention that this service must be set in the configuration file
