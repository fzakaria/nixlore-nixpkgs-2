From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Shortcuts failed to find desktop file due to wrong letter cases
Date: Mon, 07 Jun 2021 08:14:06 +0000
Message-ID: <125592.c855707806@nixpkgs.nixlore.dev>
In-Reply-To: <125592@nixpkgs.nixlore.dev>
References: <125592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125592#issuecomment-855707806
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't the bug then that the file `Alacritty.desktop` is packaged incorrectly? I.e. it should be renamed to lower case before copying to `$out/share/applications`? See https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/terminal-emulators/alacritty/default.nix#L101

Or where exactly do you see the bug?
